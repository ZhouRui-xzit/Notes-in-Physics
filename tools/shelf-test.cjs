/** Test the generated local HTML in a fresh headless Chrome profile. Run from the series root. */
const {chromium}=require('playwright');
const assert=require('node:assert/strict');
const fs=require('node:fs');
const path=require('node:path');
const {pathToFileURL,fileURLToPath}=require('node:url');
const root=process.cwd();
const target=pathToFileURL(path.join(root,'index.html')).href;
const output=path.join(root,'tmp','shelf');
fs.mkdirSync(output,{recursive:true});
async function main(){
 const browser=await chromium.launch({channel:process.env.CHROMIUM_CHANNEL||'chrome',headless:true});
 try{
 const page=await browser.newPage({viewport:{width:1440,height:1050},reducedMotion:'reduce'});
 const errors=[];
 const files=new Set();
 const gather=async()=>{
   for(const url of await page.locator('a[href]').evaluateAll(links=>links.map(a=>a.href))){
     if(!url.startsWith(target+"#"))files.add(url);
   }
 };
 page.on("pageerror",e=>errors.push(e.message));
 page.on('request',r=>{if(r.url().startsWith("http"))errors.push(r.url())});
 await page.goto(target);
 await page.waitForSelector("article img");
 assert.equal(await page.locator('#covers article').count(),10);
 assert.deepEqual(errors,[]);
 const screenshot=async name=>page.screenshot({path:path.join(output,name+'.png'),fullPage:true});
 const viewport=async (tag,w,h)=>{
   await page.setViewportSize({width:w,height:h});
   const overflow=await page.evaluate(()=>document.documentElement.scrollWidth-window.innerWidth);
   assert(overflow<=1,tag+" horizontal overflow "+overflow);
   assert(await page.evaluate(()=>[...document.images].every(el=>el.naturalWidth>0)));
 };
 await gather();
 await screenshot('wide');
 await viewport('small',390,844);await screenshot('mobile');
 await viewport('nav',1344,900);
 await page.locator('#covers a[href="#book=QFT"]').first().click();
 await page.waitForSelector('#parts');
 assert.equal(await page.locator('.subgrid a').count(),96);
 await screenshot('volume');
 await page.locator('#toggle').click();
 assert.equal(await page.locator('#parts details:not([open])').count(),0);
 await page.locator('#toggle').click();
 assert.equal(await page.locator('#parts details[open]').count(),0);
 await page.locator('#volume').selectOption('MMP-III');
 await page.waitForSelector('#parts details:nth-child(5)');
 assert((await page.locator('#parts').textContent()).includes("附录"));
 await viewport('small volume',360,800);
 await page.locator('#nav-writing').click();
 await page.waitForSelector('.guide img');
 await page.waitForFunction(()=>document.querySelector('.guide img').naturalWidth>0);
 await viewport('writing',360,800);
 await viewport('writing',1350,960);
 await gather();
 await screenshot('writing');
 await page.locator('#nav-contents').click();
 await page.waitForSelector('.tocList');
 await gather();
 await viewport('directory',375,850);await screenshot('directory');
 await page.keyboard.press('/');
 assert(await page.evaluate(()=>document.activeElement.id==='search'));
 for(const q of ['波包','简正模','LSZ','Noether','Friedmann','D3 膜','慢一倍的钟','𝑎<未收录的词>']){
    await page.locator('#search').fill(q);
    const items=page.locator('.result');
    const count=await items.count();
    console.log(q,count, count ? await items.first().locator('.where').getAttribute('href') : '');
    if(q.startsWith('𝑎')){assert.equal(count,0);continue}
    assert(count>0,q);
    await gather();
    await viewport('search '+q,380,790);
    if(q==='LSZ'){
      assert((await items.first().textContent()).includes('规划'));
      await screenshot('lookup');
    }
    if(q==='慢一倍的钟'){
      assert((await items.first().textContent()).includes('简答'));
      assert.equal(await items.first().locator('.hit a').last().getAttribute('href'),'books/String-AdS-CFT/main.pdf#page=11');
    }
 }
 await page.locator('#search').fill('波包');
 await page.locator('#scope').selectOption("QM");
 assert.equal(await page.locator('.origin:not([href="#book=QM"])').count(),0);
 await page.locator('#mode').selectOption('written');
 assert((await page.locator('.result').count())>0);
 assert.equal(await page.locator('.result .plan').count(),0);
 await page.locator('.origin').first().click();
 await page.waitForSelector('#parts');
 await page.goBack();
 await page.waitForSelector('.result');
 assert.equal(await page.inputValue('#scope'),'QM');
 assert.equal(await page.inputValue('#mode'),'written');
 assert.equal(await page.inputValue('#search'),'波包');
 await page.locator('#search').press('Escape');
 assert(await page.locator('.tocList').isVisible());
 await page.locator('#home').click();
 await page.waitForSelector('#covers');
 await page.locator('#search').fill('场');
 assert(await page.locator('#more').isVisible());
 await page.locator('#more').click();
 assert((await page.locator('.result').count())>45);
 await page.locator('#clear').click();await page.waitForSelector('#covers');
 for(const w of [320,375,430,635,770,820,1035,1280]){
   await viewport('home',w,900);
 }
 const books=await page.locator("#data").evaluate(el=>JSON.parse(el.textContent));
 let sections=0;
 for(const b of books){
   await page.goto(target+"#book="+b.id);
   await page.waitForFunction(id=>document.getElementById('volume')?.value===id,b.id);
   await page.locator('#toggle').click();
   const n=await page.locator(".subgrid a").count();
   assert.equal(n,b.sections,b.id);
   sections+=n;
   await gather();
   await viewport(b.id,320,730);
 }
 assert.equal(sections,books.reduce((n,b)=>n+b.sections,0));
 for(const url of files){
   const u=new URL(url);
   assert.equal(u.protocol,'file:');
   const filename=fileURLToPath(u);
   const relative=path.relative(root,filename);
   assert(!relative.startsWith("..")&&!path.isAbsolute(relative));
   if(!process.argv.includes('--draft')||!relative.endsWith(".zip")){
     assert(fs.existsSync(filename)&&fs.statSync(filename).size>0,relative);
   }
   if(u.hash){
     assert.match(u.hash,/^#page=[1-9]\d*$/);
     const [section,id]=relative.split(path.sep);
     const total=section==='output'?24:relative.endsWith('specimen.pdf')?8:books.find(b=>b.id===id).pages;
     assert(Number(u.hash.slice(6))<=total,url);
   }
 }
 assert.deepEqual(errors,[]);
 console.log("OK",sections,"section targets,",files.size,"distinct local destinations");
 } finally {await browser.close()}
}
main().catch(e=>{console.error(e);process.exitCode=1});

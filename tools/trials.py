"""重排同文试样和 A4 版心比较。试排字体未就绪时保留已有 PDF。"""
import argparse
import subprocess
import tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

from check import ROOT, WORK, pypdf

STUDIO = ROOT / "studio"


def compile_trial(folder, tag, font_args):
    a4 = tag.startswith("A4-")
    source = STUDIO / "a4-study.typ" if a4 else folder / "prototype.typ"
    option = ("setting=" if a4 else "trial=") + tag[-1]
    pdf = folder / (tag + ".pdf")
    command = ["typst", "compile", "--root", str(ROOT), *font_args,
               "--input", option, str(source), str(pdf)]
    run = subprocess.run(command, cwd=ROOT, capture_output=True, text=True, encoding="utf-8")
    if run.returncode or run.stderr.strip():
        raise RuntimeError(f"试排 {tag} 失败\n{run.stderr[:1700]}")
    expected = (210, 297, 1) if a4 else (176, 244, 6)
    rd = pypdf.PdfReader(pdf)
    assert len(rd.pages) == expected[2], (tag, len(rd.pages))
    for n, page in enumerate(rd.pages):
        box = page.mediabox
        for pt, mm in zip((box.width, box.height), expected):
            assert abs(float(pt) * 25.4 / 72 - mm) < .01, tag
        assert len(page.extract_text().strip()) > 12, (tag, n + 1)
    return pdf, expected


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--a4", action="store_true", help="只更新 A4 三页，无需安装试排 C 的字体")
    cli.add_argument("--font-path", type=Path, default=WORK / "fonts")
    opts = cli.parse_args()
    fonts = ["--font-path", str(opts.font_path.resolve())] if opts.font_path.is_dir() else []
    tags = ["A4-A", "A4-B", "A4-C"]
    if not opts.a4:
        tags = list("ABC") + tags
    dest = STUDIO / "proofs"
    dest.mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="trials-", dir=WORK) as tmp:
        folder = Path(tmp)
        # 试样放在 tmp 的子目录中，保持导入和参考文献相对于工程根解析。
        source = "\n".join((STUDIO / f).read_text(encoding="utf8")
                           for f in ("trial.typ", "trial-body.typ"))
        source += '\n#pagebreak()\n#bibliography("../books/MMP-II/references.bib")\n'
        (folder / "prototype.typ").write_text(source.replace('"../books/', '"/books/'),
                                              encoding="utf-8")
        with ThreadPoolExecutor(max_workers=3) as pool:
            jobs = [pool.submit(compile_trial, folder, tag, fonts) for tag in tags]
            results = [j.result() for j in jobs]
        for pdf, (width, height, count) in results:
            pdf.replace(dest / pdf.name)
            print(f"{pdf.name}  {width} × {height} mm  {count} 页")


if __name__ == "__main__":
    main()

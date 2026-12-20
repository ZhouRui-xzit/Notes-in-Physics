#import "template/lib.typ": *
#show: edition

#frontmatter()
#prose(include "chapters/00-introduction.typ")

// 按 outline.typ 中的章节键登记，可跳写。参见 README.md。
#publish((:))

#endmatter()

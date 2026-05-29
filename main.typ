#import "utils.typ": *

#let page-display(format) = context [–#h(0.3em)#counter(page).display(format)#h(0.3em)–]
#let clear-double-page() = {
  set page(numbering: none)
  pagebreak(to: "odd")
}


#set page(
  paper: "a4",
  margin: (inside: 3cm, outside: 2.5cm, top: 4.5cm, bottom: 3cm),
  numbering: "1",
  header: context if here().page() == query(<title-page>).first().location().page() {
    pad(left: -1.5cm, bottom: -2.5cm, align(left, image("images/Logo_IMI.pdf", height: 4cm)))
  } else if here().page() >= query(<start-arabic>).first().location().page() {
    if page.numbering == none { return }
    let chapter-starts = query(heading.where(level: 1)).map(h => h.location().page())
    if here().page() not in chapter-starts {
      let headings = query(heading.where(level: 1).before(here()))
      if headings.len() > 0 {
        let chapter = headings.last()
        let num = counter(heading).at(chapter.location()).first()
        let title = chapter.body
        align(center, text(fill: structure-color, font: "Myriad Pro")[#num #h(1em) #title])
      }
    }
  },
  footer: context {
    set text(fill: structure-color, font: "Alegreya Sans")

    let title-p = query(<title-page>).first().location().page()
    let arabic-p = query(<start-arabic>).first().location().page()
    let current = here().page()

    if page.numbering == none { return }

    if current == title-p {
      align(right, image("images/uzl-thesis-logo-slogan.pdf"))
    } else if current < arabic-p {
      align(center, page-display("i"))
    } else {
      align(center, page-display("1"))
    }
  },
)
#set text(size: 12pt, font: "Alegreya", weight: 500, lang: "en", hyphenate: true)
#set par(leading: 0.5em)
#show heading: it => {
  set text(font: "Alegreya Sans", weight: "semibold", fill: structure-color)
  if it.level == 1 {
    block({
      if it.numbering != none {
        context text(size: 60pt, fill: structure-color.lighten(70%))[#str(counter(heading).get().first())]
        v(-3em)
      }
      text(size: 20pt)[#it.body]
      v(1.5em)
    })
  } else if it.level == 2 {
    text(
      size: 14pt,
    )[#context numbering(it.numbering, ..counter(heading).at(here())) #it.body]
  } else {
    text(
      size: 12pt,
    )[#it.body]
  }
}
#set heading(numbering: "1.A")

#include "title_page.typ"
#clear-double-page()
#include "affidavit.typ"
#clear-double-page()
#include "abstract.typ"
#clear-double-page()
#include "outline.typ"
#clear-double-page()
#counter(page).update(1)
#include "chapters/1_introduction.typ"
#clear-double-page()
#include "chapters/2_background.typ"
#clear-double-page()
#include "chapters/3_methodology.typ"
#clear-double-page()
#include "chapters/4_results.typ"
#clear-double-page()
#include "chapters/5_discussion.typ"
#clear-double-page()
#include "chapters/6_conclusion.typ"
#clear-double-page()
#bibliography("references.bib")


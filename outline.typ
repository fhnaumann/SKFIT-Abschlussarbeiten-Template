#import "utils.typ": *

#metadata("has-content") <has-content>

#show outline.entry: it => {
  if it.level == 1 { v(0em) } else { v(-0.5em) }
  if it.level == 1 { set text(size: 14pt, weight: "semibold") }
  if it.level > 1 {}
  set text(fill: if it.level == 1 { structure-color } else { black })
  link(it.element.location())[
    #if it.element.numbering != none {
      box(width: 3em)[
        #numbering(it.element.numbering, ..counter(heading).at(it.element.location()))
      ]
    } else {
      h(0em)
    }
    #it.element.body
  ]
  h(1fr)
  context counter(page).at(it.element.location()).first()
}



#block({
  set text(fill: structure-color, font: "Alegreya Sans")
  outline(title: heading(outlined: false, numbering: none)[Contents], depth: 2)
})

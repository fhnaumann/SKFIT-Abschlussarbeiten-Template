#import "utils.typ": *

#metadata("has-content") <has-content>

#v(15em)

#block({
  set text(size: 12pt, font: "Myriad Pro")
  [
    #block({
      set text(size: 14pt, fill: structure-color)
      [
        My wonderful title of the thesis
        #parbreak()
        #text(style: "italic", font: "Alegreya Sans")[Tolle Abschlussarbeit auf Deutsch]
      ]
    })
    #v(1.5em)
    *Masterarbeit*
    #v(1.5em)
    verfasst am \
    *Institut für Medizinische Informatik*
    #v(1.5em)
    im Rahmen des Studiengangs \
    *Medizinische Informatik* \
    der Universität zu Lübeck
    #v(1.5em)
    vorgelegt von \
    *Max Mustermann*
    #v(1.5em)
    ausgegeben und betreut von \
    *Prof. Dr. habil. Sebastian Fudickar*
  ]
})

#place(bottom + left, text(font: "Myriad Pro")[Lübeck, den #fmt-date(datetime.today())])

#metadata("title-page") <title-page>

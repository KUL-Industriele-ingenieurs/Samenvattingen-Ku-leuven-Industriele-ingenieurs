#import "../../school-template.typ": *

// Laatste pagina. Namen hier aanpassen als er een auteur bijkomt.
#let auteurs = ("Ruben Ryckaert",)

#pagebreak()

#v(1fr)

// De linker- en rechtermarge verschillen: verschuif naar het midden van het blad.
#align(center, move(dx: (schoolMarginRight - schoolMarginLeft) / 2)[
  #text(size: 24pt, style: "italic")[Veel succes met de examens!]

  #v(1cm)

  #text(size: 13pt)[
    #for (i, naam) in auteurs.enumerate() [
      #if i > 0 [ \ ]
      --- #naam
    ]
  ]
])

#v(1fr)

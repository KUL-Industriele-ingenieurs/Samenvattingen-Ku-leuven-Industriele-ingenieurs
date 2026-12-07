#import "../../school-template.typ": *

// Laatste pagina. Namen hier aanpassen als er een auteur bijkomt.
#let auteurs = ("Ruben Ryckaert",)

#v(1fr)

#align(center)[
  #line(length: 35%, stroke: 0.4pt + schoolGray)
  #v(1.2em)
  #text(size: 20pt, style: "italic")[Veel succes met de examens!]

  #v(0.6cm)

  #text(size: 12pt)[
    #for (i, naam) in auteurs.enumerate() [
      #if i > 0 [ \ ]
      --- #naam
    ]
  ]
]

#v(0.5cm)

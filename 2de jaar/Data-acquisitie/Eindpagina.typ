#import "../../school-template.typ": *

// Laatste pagina. Namen hier aanpassen als er een auteur bijkomt.
#let auteurs = ("Ruben Ryckaert",)

#pagebreak(weak: true)
#align(center + horizon)[
  #image("assets/meme-raspberry-pi.png", width: 7cm)
  #v(0.8cm)
  #line(length: 35%, stroke: 0.4pt + schoolGray)
  #v(0.6cm)
  #text(size: 20pt, style: "italic")[Veel succes met de examens!]
  #v(0.4cm)
  #text(size: 12pt)[#auteurs.join(linebreak())]
]

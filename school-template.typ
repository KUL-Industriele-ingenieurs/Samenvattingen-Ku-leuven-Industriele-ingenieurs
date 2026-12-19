// school-template.typ
// Typst template for KU Leuven Industrial Engineering Summaries
// Mirrors the styling of school-macros.sty v4.2

// --- External Packages (from Typst Universe) ---
#import "@preview/unify:0.8.1": num, numrange, qty, qtyrange  // siunitx equivalent
// physica < 0.9.7 gebruikt `angle.l`, dat sinds Typst 0.15 niet meer bestaat.
// Elke aanroep van #braket / #ket / #bra brak daarop. Niet terugzetten naar 0.9.5.
#import "@preview/physica:0.9.8": *     // Physics math: derivatives, brakets, etc.
#import "@preview/cetz:0.5.2"
#import "@preview/cetz-plot:0.1.4"
#let cetz = cetz
#let chart = cetz-plot.chart
#let plot = cetz-plot.plot
#import "@preview/wrap-it:0.1.1": wrap-content, wrap-top-bottom
#import "@preview/equate:0.3.3"
#import "@preview/cetz-venn:0.2.0"
#import "@preview/oasis-align:0.4.1": *
#import "@preview/zap:0.6.0"
#let zap = zap
#import "@preview/mannot:0.4.0"
#let markrect = mannot.markrect
#let mark = mannot.mark
#let markul = mannot.markul
#let markhl = mannot.markhl
#let annot = mannot.annot
#let annot-cetz = mannot.annot-cetz
#import "@preview/fletcher:0.5.8"
#let fletcher = fletcher
#import "@preview/merman:0.1.0"
#let merman = merman

// --- Iconen (flat, SVG via Heroicons, spiegelt school-macros.sty) ---
// heroic levert de iconen als gebundelde SVG's: geen font installeren nodig,
// werkt out-of-the-box, en #hi neemt de kleur van de omringende tekst over.
#import "@preview/heroic:0.1.2": hi
#let ic-book = hi("book-open")
#let ic-pen = hi("pencil-square")
#let ic-warning = hi("exclamation-triangle")
#let ic-idea = hi("light-bulb")
#let ic-calc = hi("calculator")
#let ic-code = hi("code-bracket")
// Zelf getekend: het Heroicons-icoon snijdt een dunne "!" uit, die op tekstgrootte
// amper zichtbaar is. Hier staat een vette witte "!" in een cirkel van de tekstkleur.
#let ic-exam = context box(baseline: 0.2em, circle(radius: 0.6em, fill: text.fill, inset: 0pt,
  align(center + horizon, text(fill: white, weight: "black", size: 0.95em, font: ("Fira Sans", "Liberation Sans"))[!])))

// Shadow standard figure to support label argument for consistency with wrap-figure
#let std-figure = figure
#let figure(body, label: none, ..args) = {
  let fig = std-figure(body, ..args)
  if label != none {
    [#fig #label]
  } else {
    fig
  }
}

// Helper: wrap-figure
// Helper: wrap-figure
// Usage: #wrap-figure(image("..."), caption: [...], label: <...>, width: 50%)[ Body text... ]
#let wrap-figure(
  content,
  caption: none,
  label: none,
  width: auto,
  align: right,
  body,
) = {
  let fig = figure(content, caption: caption)
  // Attach label if provided
  let fig-with-label = if label != none {
    [#fig #label]
  } else {
    fig
  }

  context {
    // Meet alleen de figuurinhoud, niet het bijschrift. Een bijschrift breekt
    // afhankelijk van de beschikbare breedte, dus measure() gaf per
    // layout-iteratie een andere waarde: "a measured element did not stabilize"
    // gevolgd door "document did not converge within five attempts".
    let applied-width = if width == auto { measure(content).width } else { width }

    let boxed = box(fig-with-label, width: applied-width, inset: (
      left: if align == right { 1em } else { 0pt },
      right: if align == left { 1em } else { 0pt },
      bottom: 0.5em,
    ))

    wrap-content(
      boxed,
      body,
      align: align,
    )
  }
}
#let schoolBlue = rgb(41, 98, 155)
#let schoolLink = rgb(21, 88, 176) // links en verwijzingen
#let schoolRed = rgb(180, 40, 40)
#let schoolGreen = rgb(39, 174, 96)
#let schoolOrange = rgb(230, 126, 34)
#let schoolTeal = rgb(0, 150, 136)
#let schoolGray = rgb(100, 100, 100)
#let deepblue = rgb(41, 128, 185)

// --- Modern Color Palette ---
// Aliassen, bewust geen nieuwe waarden: `coral` was een tweede naam voor
// exact dezelfde RGB als schoolOrange, en brandblue/deepblue/schoolBlue zijn
// drie blauwen die nauwelijks van elkaar te onderscheiden zijn. Gebruik in
// nieuwe documenten de school*-namen; deze staan er voor bestaande bestanden.
#let schoolPurple = rgb(155, 89, 182)
#let brandblue = rgb(52, 152, 219)
#let amber = rgb(243, 156, 18)
#let coral = schoolOrange
#let slate = rgb(52, 73, 94)
#let lightgray = rgb(236, 240, 241)

// --- JetBrains / IntelliJ Light Theme (codeblokken) ---
// Gelijkgetrokken met school-macros.sty. De oude donkere VS Code-achtergrond
// combineerde met Typst's standaard (lichte) syntax highlighting: donkerblauwe
// keywords en donkergroene strings op bijna-zwart waren niet te lezen, en op
// papier vrat het een pak toner.
#let codeBackground = rgb(250, 250, 250) // body-achtergrond
#let codeTitleBar = rgb(237, 239, 242) // titelbalk
#let codeBorder = rgb(218, 222, 228) // randlijn
#let codeText = rgb(8, 8, 8) // gewone code
#let codeComment = rgb(140, 140, 140) // commentaar (IntelliJ #8C8C8C)

// --- VS Code Dark Theme Palette (bewaard voor compatibiliteit) ---
#let vscodeBlue = rgb(86, 156, 214)
#let vscodeGreen = rgb(106, 153, 85)
#let vscodeOrange = rgb(206, 145, 120)
#let vscodePurple = rgb(197, 134, 192)
#let vscodeYellow = rgb(220, 220, 170)
#let vscodeGray = rgb(133, 133, 133)
#let vscodeWhite = rgb(212, 212, 212)

// Hoeveel hoofdtitels in de linkermarge steken (spiegelt \schoolTitleOutdent
// in school-macros.sty).
#let titleOutdent = 0.9em

// Titel van het hoofdstuk waar we in zitten. Wordt gezet door de level-1
// heading rule en gelezen door frm(), zodat het formularium per hoofdstuk kan
// groeperen. Bewust via state en niet via query()/counter().at(): state volgt
// documentvolgorde en is niet layout-afhankelijk, terwijl een introspectie-
// query binnen frm de paginering laat terugkoppelen op de inhoud.
#let _current_chapter = state("school-current-chapter", none)

// --- Tabelstijl (opt-in) ---
// Booktabs-stijl: dikke lijn boven en onder, dunne onder de kop, lichtblauwe
// kop, zebrastrepen, geen verticale lijnen. Gebruik in een master-file na
// #show: project.with(...):   #show: booktabs-tabellen
// Alleen voor vakken waar de tabellen geen eigen stroke/hline zetten, anders
// komen de randen dubbel.
#let booktabs-tabellen(body) = body // standaard sinds project(); blijft voor oude aanroepen

// --- Template Function ---
#let project(
  title: "",
  course: "",
  authors: (),
  academic_year: "",
  show_disclaimer: true,
  show_outline: true,
  outline_spacing: auto,
  short_title: false,
  body,
) = {
  // Metadata
  set document(author: authors, title: title)

  // Page setup
  set page(
    paper: "a4",
    margin: (left: 1.5cm, right: 1.5cm, top: 2cm, bottom: 2cm),
    numbering: "1",
    // Paginanummer staat in de header (zoals school-macros.sty). `footer: none`
    // onderdrukt de tweede, dubbele weergave onderaan; `numbering` blijft nodig
    // zodat de inhoudsopgave en verwijzingen paginanummers kunnen tonen.
    footer: none,
    header: context {
      let page_num = counter(page).get().first()
      if page_num > 1 {
        set text(size: 9pt * 0.92, font: ("Fira Sans", "Liberation Sans"))
        // Niet `.before(here())`: de header staat bovenaan de pagina, dus een
        // hoofdstuk dat op deze pagina begint valt daarbuiten en de kopregel
        // loopt een hoofdstuk achter. Filteren op paginanummer wel correct.
        // Een hoofdstuk dat halverwege deze pagina begint telt niet mee: de
        // pagina begint dan nog in het vorige hoofdstuk. Alleen een hoofdstuk
        // bovenaan de pagina (binnen 4 cm van de rand) neemt de kopregel over.
        let this-page = here().page()
        let headers = query(heading.where(level: 1)).filter(h => {
          let loc = h.location()
          loc.page() < this-page or (loc.page() == this-page and loc.position().y < 4cm)
        })
        let last_header = if headers.len() > 0 { headers.last().body } else { [] }

        grid(
          columns: (1fr, 1fr),
          align(left, last_header), align(right, text(weight: "bold")[#page_num]),
        )
        v(-0.5em)
        line(length: 100%, stroke: 0.3pt)
      }
    },
  )

  // Typography: Fira Sans (body & headers) + Fira Math + Fira Code
  // Loaded from project fonts/ directory
  set text(font: ("Fira Sans", "Liberation Sans"), lang: "nl", size: 10pt)
  show math.equation: set text(font: ("Fira Math", "New Computer Modern Math"))
  // Formules licht vergroot (+8%), gelijk aan \DeclareMathSizes in school-macros.sty.
  show math.equation: set text(size: 1.08em)
  // Ruime regelafstand (0.68em ~ 138-140% bij 10pt Fira Sans) voor comfortabel
  // lezen over de volle A4-breedte, met duidelijke alinea-scheiding (1.1em).
  set par(leading: 0.68em, first-line-indent: 0pt, spacing: 1.1em, justify: true)
  // "1.1" zonder sluitpunt, gelijk aan \thesection in school-macros.sty.
  // Stond op "1.1.", waardoor Typst "3." / "3.1." zette en LaTeX "3" / "3.1".
  set heading(numbering: "1.1")

  show raw: set text(font: ("Fira Code", "Liberation Mono"), size: 1em)
  // Math uses Typst's default New Computer Modern Math (serif, matching Charter body text)

  // Override emptyset to use sans-serif glyph for visual consistency
  show sym.emptyset: set text(font: ("Fira Sans", "Liberation Sans"))

  // Links en kruisverwijzingen: blauw en onderlijnd, zodat je ziet dat ze
  // klikbaar zijn. Zelfde kleur als schoolLink in school-macros.sty. Een @ref
  // valt niet onder `show link`, dus die krijgt een eigen regel.
  show link: set text(fill: schoolLink)
  show link: underline.with(stroke: 0.6pt + schoolLink, offset: 1.5pt)
  show ref: set text(fill: schoolLink)
  show ref: underline.with(stroke: 0.6pt + schoolLink, offset: 1.5pt)

  // Nummering "hoofdstuk.figuur" (bv. 2.1). De teller wordt per hoofdstuk
  // gereset in de level-1 heading rule hieronder.
  //
  // Dit verving een handgeschreven `show std-figure` rule die het bijschrift
  // zelf opbouwde. Die had drie fouten: het supplement stond hardgecodeerd op
  // het Engelse "Figure", het hele bijschrift werd vet, en een @verwijzing
  // toonde de kale figuurteller ("Figure 3") terwijl het bijschrift
  // "Figure 3.5" zei. Via de ingebouwde nummering klopt alles vanzelf en volgt
  // het supplement de taalinstelling (lang: "nl") -> "Figuur" / "Tabel".
  set std-figure(numbering: n => numbering("1.1", counter(heading).get().first(), n), gap: 0.65em)
  show std-figure: set block(above: 1.25em, below: 1.25em)

  // Caption styling: klein Fira Sans, alleen het label semibold (spiegelt
  // \captionsetup{font={small,sf}, labelfont=bf} in school-macros.sty)
  show std-figure.caption: it => text(
    size: 0.9em * 0.92,
    font: ("Fira Sans", "Liberation Sans"),
  )[#text(weight: "semibold")[#it.supplement #context it.counter.display(it.numbering)#it.separator]#it.body]

  // List styling: strakker dan alinea-afstand (1.1em), ruimer dan regelafstand (0.68em)
  set list(indent: 1.6em, body-indent: 0.5em, spacing: 0.72em)
  set enum(indent: 1.6em, body-indent: 0.5em, spacing: 0.72em)

  // Standaard tabelstijl (open-kop booktabs, puur wit):
  // - Geen bovenlijn, geen achtergrondvulling, geen verticale lijnen.
  // - Stevige ankerlijn onder de kop (1.1pt), flinterdunne rijscheiding (0.35pt),
  //   rustige afsluitlijn onderaan (0.75pt).
  // - Kop in SemiBold (600) met strong-delta 0, zodat *...* in koppen niet
  //   doorschiet naar FiraSans-Black (900).
  // - Kolom 1 in Medium (500) met strong-delta 100 voor snelle scanbaarheid.
  // - Links uitgelijnde cellen (justify: false voorkomt gaten in smalle kolommen)
  //   en tabulaire cijfers voor strak uitgelijnde getallen.
  show table: set text(size: 9.2pt, number-width: "tabular")
  show table: set par(justify: false, leading: 0.58em)
  set table(
    align: start + top,
    inset: (x: 9pt, y: 6.5pt),
    fill: none,
    stroke: (x, y) => (
      top: if y == 1 { 1.1pt + luma(40) }
           else if y > 1 { 0.35pt + luma(228) }
           else { none },
      bottom: none,
      left: none,
      right: none,
    ),
  )
  show table.cell.where(y: 0): it => {
    set strong(delta: 0)
    set text(weight: "semibold", size: 8.8pt, fill: luma(25))
    it
  }
  show table.cell.where(x: 0): it => {
    if it.y > 0 {
      set strong(delta: 100)
      set text(weight: "medium", fill: luma(25))
      it
    } else { it }
  }
  show table: it => align(center, block(
    above: 0.85em,
    below: 0.85em,
    breakable: true,
    stroke: if it.stroke == none { none } else { (bottom: 0.75pt + luma(110)) },
    it,
  ))

  show heading: set text(font: ("Fira Sans", "Liberation Sans"), weight: "bold")

  show heading.where(level: 1): it => {
    // Reset figure counters on every new chapter
    counter(std-figure.where(kind: image)).update(0)
    counter(std-figure.where(kind: table)).update(0)
    counter(std-figure.where(kind: raw)).update(0)
    _current_chapter.update(it.body)
    // Niveau 1 en 2 krijgen een liniaal, zoals \chapter en \section in
    // school-macros.sty. `above`/`below` op het buitenste block (i.p.v. #v())
    // klapt netjes in aan de bovenrand van een pagina en volgt de nabijheidsregel
    // (~2.5x meer ruimte erboven dan eronder).
    block(above: 2.0em, below: 0.75em, breakable: false, sticky: true, pad(left: -titleOutdent)[
      #text(size: 15pt)[#if it.numbering != none { counter(heading).display(it.numbering) + h(0.5em) }#it.body]
      #v(-10pt)
      #line(length: 100%, stroke: 0.6pt)
    ])
  }

  // Niveau 2 = \section in school-macros.sty: ook een liniaal en ook in de marge.
  show heading.where(level: 2): it => block(above: 1.75em, below: 0.65em, breakable: false, sticky: true, pad(left: -titleOutdent)[
    #text(size: 12.2pt)[#if it.numbering != none { counter(heading).display(it.numbering) + h(0.5em) }#it.body]
    #v(-8.5pt)
    #line(length: 100%, stroke: 0.4pt)
  ])

  show heading.where(level: 3): it => block(above: 1.5em, below: 0.7em, breakable: false, sticky: true)[
    #text(size: 11pt)[#if it.numbering != none { counter(heading).display(it.numbering) + h(0.5em) }#it.body]
  ]

  show heading.where(level: 4): it => block(above: 1.25em, below: 0.58em, breakable: false, sticky: true)[
    #text(size: 10pt, weight: "semibold")[#if it.numbering != none { counter(heading).display(it.numbering) + h(0.45em) }#it.body]
  ]

  // Title Page
  if not short_title {
    // Verdeling met fr-spacers i.p.v. vaste cm-sprongen en een `v(-5cm)` hack.
    // Alles in Fira Sans: auteur en jaartal stonden in Charter terwijl titel en
    // vak in Fira Sans stonden. Logo van 50% naar 32% breedte.
    align(center)[
      #set text(font: ("Fira Sans", "Liberation Sans"))
      #v(3fr)
      #text(size: 2.4em, weight: "bold")[#title]
      #v(0.7cm)
      #text(size: 1.35em, fill: luma(70))[#course]
      #v(0.9cm)
      #line(length: 35%, stroke: 1pt + schoolBlue)
      #v(0.9cm)
      #text(size: 1.1em)[#authors.join(", ")]
      #v(0.35cm)
      #text(size: 1.1em, fill: luma(70))[#academic_year]
      #v(4fr)
      // De asset was 600x600 met het logo (540x193) ergens in het midden;
      // daardoor zweefde hij met veel lege ruimte eromheen. Nu bijgesneden.
      #image("assets/Ku Leuven logo.png", width: 38%)
      #v(0.8cm)
      #text(size: 1em, weight: "medium")[KU Leuven] \
      #v(-4pt)
      #text(size: 0.85em, fill: luma(70))[Faculteit Industriële Ingenieurswetenschappen]
      #v(2fr)
    ]
    pagebreak()
  } else {
    // Compact Header for short_title: true
    block(width: 100%, inset: (bottom: 5pt), {
      grid(
        columns: (1fr, auto),
        column-gutter: 1em,
        align(left + horizon)[
          #text(size: 1.8em, weight: "bold", font: "Fira Sans", fill: black)[#title] \
          #v(-2pt)
          #text(size: 1.1em, font: "Fira Sans", style: "italic", fill: luma(100))[#course] \
          #v(-2pt)
          #text(size: 1em)[#authors.join(", ")]
        ],
        align(right + horizon)[
          #image("assets/Ku Leuven logo.png", width: 80pt)
        ],
      )
      v(-12pt)
      line(length: 100%, stroke: 1.5pt + schoolBlue)
    })
  }

  if show_disclaimer {
    // Disclaimer / Intro
    block(
      width: 100%,
      fill: luma(250),
      inset: 12pt,
      radius: 4pt,
      stroke: (left: 3pt + schoolBlue),
      [
        *Disclaimer:* Deze samenvattingen zijn beschikbaar op GitHub. Ze zijn gemaakt in LaTeX en Typst. Bijdragen helpt je git, LaTeX en Typst te leren die je sowieso gaat nodig hebben voor groepsprojecten en je master. Je kunt bijdragen aan de documenten zodat we gezamenlijk betere samenvattingen kunnen maken.\
        Draag gerust bij: #link("https://github.com/KUL-Industriele-ingenieurs/Samenvattingen-Ku-leuven-Industriele-ingenieurs")[GitHub Repository] \
      ],
    )
    v(2em)
  }

  if show_outline {
    // Table of Contents (styled to match LaTeX)
    {
      set text(font: ("Fira Sans", "Liberation Sans"))
      // Zwart. `show link` hierboven kleurt alles wat een link is schoolBlue,
      // en in de inhoudsopgave is elk item een link -- een volledig blauwe
      // inhoudstabel is onrustig en zegt niets.
      show link: set text(fill: black)
      show underline: it => it.body
      set outline.entry(fill: repeat[.#h(4pt)])
      show outline.entry.where(level: 1): it => {
        v(8pt)
        strong(it)
      }
      show outline.entry.where(level: 2): set pad(left: 1.5em)
      show outline.entry.where(level: 3): set pad(left: 3em)
      show: it => if outline_spacing != auto { set par(spacing: outline_spacing, leading: 0.4em); it } else { it }
      outline(indent: auto)
    }
    pagebreak()
  }

  // Content
  body
}
// --- Custom Boxes (Mirrors tcolorbox schoolbox) ---

// Variant D: geen balk, geen icoon. Gekleurde titel als aanloop in de lopende
// tekst, en bij theorie, concept, theorem en formule een dunne lijn in de
// typekleur boven en onder (`rules: "both"`). Een oefening krijgt alleen een
// lijn erboven (`"top"`): oefeningen staan vaak na elkaar en de lijn scheidt
// ze. Voorbeeld en waarschuwing krijgen geen lijn. Spiegelt school-macros.sty.
//
// Variant C had een gekleurde balk links over de hele hoogte van het kader. Op
// een pagina met drie of vier callouts gaf dat evenveel verticale strepen, en de
// icoontjes trokken meer aandacht dan de titel. Variant C verving op zijn beurt
// een volledig omkaderde box met gevulde titeltab.
//
// `icon` en `bg` blijven in de signatuur staan zodat bestaande aanroepen blijven
// werken, maar ze worden niet meer getoond.
#let calloutGreen = rgb("#1e8449")
#let schoolbox(title, color, icon: none, bg: none, rules: none, body) = {
  // Kleuren naar functie: waarschuwing amber, voorbeeld grijs, oefening groen,
  // de rest blauw. `bg: white` geeft een wit vlak (oefening), zodat figuren met
  // een witte achtergrond niet als losse rechthoek in het kader staan.
  let c = if color == schoolRed { rgb("#b45f06") } else if color == calloutGreen { calloutGreen } else if color == schoolGreen { rgb("#5f6b7a") } else { rgb("#1f5fa8") }
  block(width: 100%, breakable: true, above: 1.15em, below: 1.15em,
    fill: if bg == white { white } else { c.lighten(95%) }, stroke: (left: 2pt + c),
    inset: (left: 11pt, right: 10pt, y: 8.5pt), {
      if title != none and title != "" {
        block(sticky: true, below: 0.6em, text(weight: "bold", fill: c)[#title])
      }
      body
    })
}

#let theorie(title: "Theorie", body) = schoolbox(title, schoolBlue, rules: "both", body)
#let voorbeeld(title: "Voorbeeld", body) = schoolbox(title, schoolGreen, body)
#let waarschuwing(title: "Let Op!", body) = schoolbox(title, schoolRed, body)
#let concept(title: "Concept", body) = schoolbox(title, schoolTeal, rules: "both", body)
#let form(title: "Formule", body) = schoolbox(title, schoolOrange, rules: "both", body)
#let theorem(title: "Theorem", body) = schoolbox(title, deepblue, rules: "both", body)
#let oefening(title: "Oefening", body) = schoolbox(title, calloutGreen, bg: white, rules: "top", body)

// --- Code Block (accentbalk links, ontwerp B) ---
// Geen kader: alleen een blauwe balk links. De titel staat in het blok zelf,
// niet in een aparte balk. Regelnummers krijgen een eigen kolom via
// `show raw.line`, zodat ze niet tegen de code of de rand lopen.

#let codeGutter = rgb(155, 158, 163) // regelnummers
#let codeGutterRule = rgb(224, 227, 232) // scheidingslijn nummers/code

#let codeblock(lang: "txt", title: none, body) = {
  block(
    width: 100%,
    above: 1.1em,
    below: 1.1em,
    fill: codeBackground,
    stroke: (left: 2.5pt + schoolBlue),
    inset: (left: 8pt, right: 8pt, top: 7pt, bottom: 7pt),
    {
      // Titelregel in het blok zelf
      if title != none {
        block(below: 5pt)[
          #text(fill: schoolBlue, font: "Fira Sans", size: 9.5pt, weight: "bold")[#title]
          #h(0.4em)
          #text(fill: codeComment, font: ("Fira Code", "Liberation Mono"), size: 8pt)[[#lang]]
        ]
      }
      // Code. Geen `fill` op de tekst: dan blijft Typst's syntax highlighting intact.
      set text(font: ("Fira Code", "Liberation Mono"), size: 10pt)
      show raw.line: it => {
        box(width: 6mm, align(right, text(
          fill: codeGutter,
          size: 8pt,
          str(it.number),
        )))
        box(width: 0.4pt, height: 1.1em, fill: codeGutterRule)
        h(3mm)
        it.body
      }
      body
    },
  )
}

// --- Math Helpers ---

#let mat(..args) = math.mat(..args)
#let vec(..args) = math.vec(..args)
#let dif = math.dif
#let diff(num, den) = $frac(dif #num, dif #den)$
#let pdiff(num, den) = $frac(∂ #num, ∂ #den)$

#let RR = $bb(R)$
#let ZZ = $bb(Z)$
#let QQ = $bb(Q)$
#let CC = $bb(C)$
#let NN = $bb(N)$

// --- Units ---
#let unit(content) = text(font: "Fira Sans", size: 0.9em)[#content]

// ============================================================================
//                           FORMULA SYSTEM (frm)
// ============================================================================

// State to collect formularium entries
#let _formularium_entries = state("formularium-entries", ())
#let _formularium_counter = counter("formularium-counter")

// Zet een formule in displaystyle, maar alleen als het echt een losse
// vergelijking is. Sommige frm()-aanroepen geven een heel content-blok mee met
// eigen #v()-ruimte eromheen (nodig voor mannot-annotaties boven en onder de
// formule); dat in math.equation wikkelen slikte die ruimte op en liet de
// annotaties over de omringende tekst vallen.
#let _as-display(formula) = {
  if type(formula) == content and formula.func() == math.equation {
    if formula.at("block", default: false) { formula } else { math.equation(block: true, formula) }
  } else {
    formula
  }
}

// frm: Display a formula box (orange) and register it for the formularium
// Usage: #frm("Wet van Ohm", $U = I dot R$, [Beschrijving...])
#let frm(title, formula, description) = {
  _formularium_counter.step()
  context {
    let idx = _formularium_counter.get().first()
    let sect = _current_chapter.get()
    [#metadata(none)#label("frm-" + str(idx))]
    // Bewust niets positie-afhankelijks in de state: paginanummer en hoofdstuk
    // worden bij het afdrukken uit de bijbehorende <frm-N> label-locatie gehaald.
    // Ze hier opslaan koppelt de inhoud van het formularium terug op de layout
    // (het formularium verschuift zelf de paginanummers), waardoor documenten
    // met veel formules niet convergeerden: "a measured element did not
    // stabilize" / "document did not converge within five attempts".
    _formularium_entries.update(entries => {
      entries.push((title: title, formula: formula, description: description, idx: idx, section: sect))
      entries
    })
  }
  block(width: 100%, breakable: false, above: 1.1em, below: 1.1em, inset: (x: 13pt, y: 2pt))[
    #text(size: 0.85em, weight: "bold", fill: rgb("#1f3a5f"), tracking: 0.04em)[#upper(title)]
    #v(0.25em)
    #align(center, _as-display(formula))
    #v(0.25em)
    #text(size: 0.9em)[#description]
  ]
}

// Section divider for formularium (blue line with centered title)
// Lijn - titel - lijn, zoals \printSectionFormulas in school-macros.sty.
// Bewust met inline `box(width: 1fr)` en niet met een grid van (1fr, auto, 1fr)
// met daarin `line(length: 100%)`: een relatieve lengte binnen een fr-kolom is
// een circulaire meting, en die liet documenten met een formularium niet meer
// convergeren ("a measured element did not stabilize").
#let _formularium_divider(title) = {
  v(10pt)
  block(width: 100%, {
    box(width: 1fr, line(length: 100%, stroke: 0.6pt + schoolBlue))
    h(1em)
    text(size: 0.9em, weight: "bold", font: "Fira Sans", fill: schoolBlue, baseline: -0.25em)[#title]
    h(1em)
    box(width: 1fr, line(length: 100%, stroke: 0.6pt + schoolBlue))
  })
  v(6pt)
}

// Formularium card (used in the printed formularium) — matches LaTeX \formulariumcard
#let _formularium_card(entry, page) = {
  v(4pt)
  block(width: 100%, breakable: false, [
    #grid(
      columns: (auto, 1fr, auto),
      gutter: 0.5em,
      [*#entry.title*], none, link(label("frm-" + str(entry.idx)), text(size: 0.75em, fill: schoolBlue)[p.#page]),
    )
    #v(2pt)
    #align(center, text(size: 1.1em)[#_as-display(entry.formula)])
    #v(2pt)
    #text(size: 0.9em, style: "italic")[#entry.description]
  ])
  v(4pt)
}

// Doorloopt de entries en zet een sectiescheiding zodra het hoofdstuk wisselt.
// _formularium_divider bestond al maar werd nergens aangeroepen, waardoor het
// formularium één platte lijst was terwijl de LaTeX-kant per sectie groepeert.
// Groepeert per hoofdstuk, zoals \printSectionFormulas in school-macros.sty.
// De scheiding hangt alleen af van entry.section, dat in documentvolgorde is
// vastgelegd -- niet van een query hier, want daarmee ging de paginering
// terugkoppelen op de inhoud van het formularium.
#let _formularium_body(entries) = {
  let current = none
  for entry in entries {
    let sect = entry.at("section", default: none)
    if sect != current {
      if sect != none { _formularium_divider(sect) }
      current = sect
    }
    let hits = query(label("frm-" + str(entry.idx)))
    let page = if hits.len() > 0 { hits.first().location().page() } else { 0 }
    _formularium_card(entry, page)
  }
}

// Print formularium (single column)
#let printformularium() = {
  heading(numbering: none)[Formularium]
  context {
    let entries = _formularium_entries.final()
    if entries.len() == 0 {
      emph[Nog geen formules geregistreerd.]
    } else {
      _formularium_body(entries)
    }
  }
}

// Print formularium (two columns)
#let printformulariumtwocol() = {
  heading(numbering: none)[Formularium]
  context {
    let entries = _formularium_entries.final()
    if entries.len() == 0 {
      emph[Nog geen formules geregistreerd.]
    } else {
      columns(2, _formularium_body(entries))
    }
  }
}

// ============================================================================
//                           SYMBOL SYSTEM (sym)
// ============================================================================

// State to collect symbol entries and track which symbols have been defined
#let _symbol_entries = state("symbol-entries", ())
#let _symbol_defined = state("symbol-defined", ())

// symbool: Define a symbol on first use (shows inline box), subsequent uses just render the symbol
// Usage: #symbool($alpha$, "Hoekversnelling", "rad/s²")
#let symbool(symbol, description, unit) = {
  let sym_key = repr(symbol)
  context {
    let defined = _symbol_defined.get()
    if sym_key not in defined {
      // First use: show definition box and register
      let current_page = here().page()
      _symbol_defined.update(d => {
        d.push(sym_key)
        d
      })
      _symbol_entries.update(entries => {
        entries.push((symbol: symbol, description: description, unit: unit, page: current_page))
        entries
      })
      // Een compacte definitieregel. Dit was een blok in een blok met ruime
      // marges; drie symbolen na elkaar lazen als een kapotte opsomming en
      // braken de leesloop van de lopende tekst.
      block(
        width: 100%,
        above: 0.5em,
        below: 0.5em,
        stroke: (left: 2pt + schoolGray),
        inset: (left: 7pt, top: 1pt, bottom: 1pt),
        [
          *$#symbol$* --- #description #h(1fr) #text(size: 0.85em, fill: schoolGray, font: "Fira Sans")[#unit]
        ],
      )
    } else {
      // Subsequent use: just show the symbol
      $#symbol$
    }
  }
}

// Print symbol list as a table
#let printsymbols() = {
  heading(numbering: none)[Symbolenlijst]
  context {
    let entries = _symbol_entries.final()
    if entries.len() == 0 {
      emph[Nog geen symbolen geregistreerd.]
    } else {
      table(
        columns: (auto, 1fr, auto, auto),
        align: (center, left, left, right),
        table.header([Symbool], [Beschrijving], [Eenheid], [Pagina]),
        ..for entry in entries {
          (
            $#entry.symbol$,
            entry.description,
            entry.unit,
            str(entry.page),
          )
        },
      )
    }
  }
}

// --- Styling Helpers ---
// Rood in de lopende tekst leest schreeuwerig: \belangrijk is nu gewoon vet.
#let important(content) = text(weight: "bold")[#content]
#let belangrijk = important  // Dutch alias matching LaTeX \belangrijk
#let term(content) = text(fill: schoolBlue, weight: "bold")[#content]
// LaTeX: \keyterm{...} = \textbf{\color{schoolBlue!80!black}...}
// De oude definitie was `strong(content)` met de comment "uses the global strong
// style with darkened blue", maar er is geen `show strong` rule in dit bestand:
// keyterm was gewoon vet en week dus af van de LaTeX-kant.
#let keyterm(content) = text(fill: schoolBlue.darken(20%), weight: "bold")[#content]

// --- Exam & Annotation Helpers ---
// Zelfde rustige vorm als examenbox in school-macros.sty: blauw keyterm-label
// met icoon en cursieve tekst. Dit had een rode balk links en een rood label,
// wat een stuk schreeuweriger stond dan de LaTeX-kant.
#let examenbox(body) = block(
  width: 100%,
  above: 1.25em,
  below: 1.25em,
  [
    #keyterm[#ic-exam#h(0.25em)EXAMENTIP:]#h(0.35em)#emph(body)
  ],
)

#let TODO(msg) = text(fill: red, weight: "bold", font: "Fira Sans")[\[TODO: #msg\]]
#let FIXME(msg) = text(fill: red, weight: "bold", font: "Fira Sans")[\[FIXME: #msg\]]
#let NOTE(msg) = text(fill: schoolOrange, weight: "bold", font: "Fira Sans")[\[NOTE: #msg\]]
#let citeme = text(fill: red, font: "Fira Sans")[\[CITATIE NODIG\]]

// --- Figuurstijl (2026-11): zelf getekende diagrammen met CeTZ ---
// Vlak en licht: witte blokken met een dunne gekleurde rand, grijsblauwe pijlen met kleine
// pijlpunten, een zachte achtergrondkader voor een groep, genummerde bolletjes voor volgorde.
// Kleurbetekenis: blauw = hoofdstappen, teal = samenvattend/resultaat, oranje = toepassing/gebruik,
// grijs = neutraal. Tekst 9 pt, titel vet, ondertitel 7,5 pt in slate.
// Gebruik: #figure(fig-canvas({ fig-kader((0,0),(7,6)); fig-blok((0.3,4),(3.4,5.4), [Titel], "a", sub: [uitleg], nr: 1);
//   fig-pijl-lijn((1,2),(1,4)) }), caption: [..], label: <fig:..>)  // coördinaten in cm
#let fig-pijl = (start: "stealth", end: "stealth", fill: slate, scale: 0.55)        // dubbele pijl
#let fig-pijl-enkel = (end: "stealth", fill: slate, scale: 0.55)                    // enkele pijl
#let fig-lijn = 0.8pt + slate
#let fig-canvas(..args) = text(size: 9pt, cetz.canvas(..args))
#let fig-kader(p0, p1, kleur: schoolBlue) = {
  import cetz.draw: *
  rect(p0, p1, radius: 0.4, fill: kleur.lighten(93%), stroke: none)
}
// Blok met titel, optionele ondertitel en optioneel nummerbolletje linksboven. p0 = linksonder, p1 = rechtsboven.
#let fig-blok(p0, p1, titel, naam, sub: none, kleur: schoolBlue, nr: none, vul: white) = {
  import cetz.draw: *
  rect(p0, p1, radius: 0.25, fill: vul, stroke: 0.7pt + kleur, name: naam)
  if nr != none {
    circle((p0.at(0), p1.at(1)), radius: 0.24, fill: kleur, stroke: none)
    content((p0.at(0), p1.at(1)), text(fill: white, weight: "bold", size: 8pt)[#nr])
  }
  content(naam, align(center)[*#titel*#if sub != none [ \ #text(size: 7.5pt, fill: slate)[#sub]]])
}
// Blok met linkse lijst (bv. "Use: ..."): titel vet, daaronder regels.
#let fig-lijstblok(p0, p1, titel, regels, naam, kleur: schoolOrange) = {
  import cetz.draw: *
  rect(p0, p1, radius: 0.25, fill: kleur.lighten(88%), stroke: 0.7pt + kleur, name: naam)
  content(naam, align(left)[*#titel* \ #text(size: 8pt)[#regels.join(linebreak())]])
}
#let fig-pijl-lijn(a, b, dubbel: true) = {
  import cetz.draw: *
  line(a, b, mark: if dubbel { fig-pijl } else { fig-pijl-enkel }, stroke: fig-lijn)
}
// Flowchart met fletcher in dezelfde stijl: #fig-diagram(node(...), edge(...)). Standaardwaarden zijn overschrijfbaar.
#let fig-diagram(..args) = text(size: 9pt, fletcher.diagram(
  node-stroke: 0.7pt + schoolBlue,
  node-fill: white,
  node-corner-radius: 4pt,
  node-inset: 7pt,
  edge-stroke: fig-lijn,
  spacing: (1.2cm, 1cm),
  ..args,
))

// --- Chapter Outline (Local TOC per chapter) ---
// Usage: Place #chapter-outline() right after the level-1 heading of a chapter.
// It will render a simple table of contents showing only the level-2 sections within that chapter.
#let chapter-outline() = {
  context {
    let loc = here()
    // Find all level-1 headings in the document
    let all-h1 = query(heading.where(level: 1))

    // Find the current chapter (the last level-1 heading before this point)
    let current-chapter = none
    let current-idx = -1
    for (i, hd) in all-h1.enumerate() {
      if hd.location().position().page <= loc.position().page {
        current-chapter = hd
        current-idx = i
      }
    }

    if current-chapter == none { return }

    // Determine the boundary: the next level-1 heading (or end of document)
    let next-chapter = if current-idx + 1 < all-h1.len() {
      all-h1.at(current-idx + 1)
    } else {
      none
    }

    // Query only level-2 headings
    let sub-headings = query(heading.where(level: 2))

    // Filter to only headings within this chapter using location comparison
    // This prevents headings from an earlier chapter on the same page from leaking in
    let current-loc = current-chapter.location()
    let chapter-headings = sub-headings.filter(entry => {
      let entry-loc = entry.location()
      let ep = entry-loc.position().page
      let ey = entry-loc.position().y
      let cp = current-loc.position().page
      let cy = current-loc.position().y
      // Must be after current chapter heading
      let after-current = ep > cp or (ep == cp and ey > cy)
      // Must be before next chapter heading
      let before-next = if next-chapter != none {
        let np = next-chapter.location().position().page
        let ny = next-chapter.location().position().y
        ep < np or (ep == np and ey < ny)
      } else {
        true
      }
      after-current and before-next
    })

    if chapter-headings.len() == 0 { return }

    // Render a clean, simple outline
    v(4pt)
    text(weight: "bold", size: 10pt)[Inhoud]
    v(4pt)
    for entry in chapter-headings {
      let num = if entry.numbering != none {
        counter(heading).at(entry.location()).map(str).join(".") + ". "
      }
      block(spacing: 0.5em)[
        #num#entry.body
        #box(width: 1fr, repeat[.#h(4pt)])
        #text(size: 9pt)[#entry.location().position().page]
      ]
    }
    v(8pt)
  }
}

// --- Chapter Page Styling ---
// Eigen show rule voor de kop op deze pagina. De `set text(size: 2.5em)` die
// hier stond deed niets: de level-1 show rule in project() zet een expliciete
// tekstgrootte en wint daarvan. Resultaat was een normaal kleine kop, mét de
// liniaal en de linkeruitspringing van een gewone hoofdstuktitel, midden op
// een verder lege pagina.
#let chapter_page(title, label: none) = {
  pagebreak(weak: true)
  set page(header: none) // Hide header on chapter pages
  [
    #show heading.where(level: 1): it => {
      // Dezelfde boekhouding als de gewone level-1 rule
      counter(std-figure.where(kind: image)).update(0)
      counter(std-figure.where(kind: table)).update(0)
      counter(std-figure.where(kind: raw)).update(0)
      _current_chapter.update(it.body)
      align(center)[
        #text(size: 2.4em, font: ("Fira Sans", "Liberation Sans"), weight: "bold")[
          #if it.numbering != none { counter(heading).display(it.numbering) + h(0.5em) }#it.body
        ]
        #v(0.6em)
        #line(length: 60%, stroke: 2pt + schoolBlue)
      ]
    }
    #v(1fr)
    #heading(level: 1, outlined: true)[#title]
    #if label != none { label }
    #v(1.4fr)
  ]
  pagebreak(weak: true)
}

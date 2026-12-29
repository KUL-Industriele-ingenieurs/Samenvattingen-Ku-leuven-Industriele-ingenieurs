// school-template.typ
// Typst template for KU Leuven Industrial Engineering Summaries
// Zelfde look als school-macros.sty v5.0. Verander je hier iets aan de stijl,
// doe het dan ook daar.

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

// --- Icoon van de examentip ---
// Zelf getekend: een vette witte "!" in een cirkel van de tekstkleur.
#let ic-exam = context box(circle(radius: 0.6em, fill: text.fill, inset: 0pt,
  align(center + horizon, text(fill: white, weight: "black", size: 0.95em, font: ("Fira Sans", "Liberation Sans"))[!])))

// --- Bladspiegel ---
// De tekstkolom is 15,2 cm: ongeveer 95 tekens per regel. Met marges van 1,5 cm
// waren dat er bijna 120 en verloor je bij het lezen de volgende regel. De
// nummers van de titels hangen in de brede linkermarge.
#let schoolMarginLeft = 2.1cm
#let schoolMarginRight = 1.4cm
#let schoolTextWidth = 21cm - schoolMarginLeft - schoolMarginRight
#let schoolFont = ("Fira Sans", "Liberation Sans")

// Verkleint inhoud die breder is dan de beschikbare breedte. Inhoud met een
// `context` (cetz, mannot) kan bij het meten per layout-ronde verschillen, daarom
// meet je formules alleen als ze dat niet bevatten (zie _pas-formule).
#let _pas(body) = layout(size => {
  let w = measure(body).width
  if w > size.width + 0.5pt { scale(size.width / w * 100%, reflow: true, body) } else { body }
})
#let _meetbaar(f) = {
  let r = repr(f)
  not r.contains("context") and not r.contains("metadata") and not r.contains("layout(")
}
#let _pas-formule(f) = if _meetbaar(f) { _pas(f) } else { f }

// Shadow standard figure to support label argument for consistency with wrap-figure
#let std-figure = figure
#let figure(body, label: none, ..args) = {
  // Een tekening (cetz, fletcher, fig-canvas) die breder is dan de kolom wordt verkleind.
  // Tabellen en code blijven staan, zodat Typst zelf het juiste soort figuur herkent.
  let tekening = (type(body) == content and repr(body.func()) in ("context", "box", "styled")
    and not repr(body).contains(regex("table\\(|raw\\(|grid\\(")))
  let fig = if tekening and "kind" not in args.named() {
    std-figure(_pas(body), kind: image, ..args)
  } else { std-figure(body, ..args) }
  if label != none {
    [#fig #label]
  } else {
    fig
  }
}

// wrap-it splitst een genummerde lijst in twee lijsten als ze onder de figuur
// doorloopt, en de tweede begint dan opnieuw bij 1. Vaste nummers voorkomen dat.
#let _nummer-lijsten(body) = {
  if type(body) != content or not body.has("children") { return body }
  let n = 0
  let uit = ()
  for kind in body.children {
    if kind.func() == enum.item {
      n = if kind.at("number", default: auto) in (auto, none) { n + 1 } else { kind.number }
      uit.push(enum.item(n, kind.body))
    } else if kind.func() == list.item {
      // Een punt blijft heel, anders krijgt de rest onder de figuur een eigen bullet.
      n = 0
      uit.push(list.item(block(kind.body)))
    } else {
      if kind.func() != parbreak and kind != [ ] { n = 0 }
      uit.push(kind)
    }
  }
  uit.join()
}

// Figuur met tekst ernaast.
// Usage: #wrap-figure(image("..."), caption: [...], label: <...>, width: 50%)[ Body text... ]
//
// Zonder `width` telt de breedte van de inhoud. De bestaande cm-maten zijn gekozen
// bij een kolom van 18 cm, dus een afbeelding krimpt mee met de kolom, en geen
// enkele figuur neemt meer dan 55 % in: anders blijft er te weinig tekst over.
#let wrap-figure(
  content,
  caption: none,
  label: none,
  width: auto,
  align: right,
  body,
) = context {
  // Meet alleen de figuurinhoud, niet het bijschrift. Een bijschrift breekt
  // afhankelijk van de beschikbare breedte, dus measure() gaf per
  // layout-iteratie een andere waarde: "a measured element did not stabilize"
  // gevolgd door "document did not converge within five attempts".
  let vast = type(width) == length
  let eigen-maat = content.func() == image and type(content.at("width", default: auto)) in (length, relative) and measure(content).width > 0pt
  let w = if vast and not eigen-maat { measure(content, width: width).width } else { measure(content).width }
  let krimp = if content.func() == image { schoolTextWidth / 18cm } else { 1 }
  let breedte = calc.min((if vast { width } else { w }) * krimp, schoolTextWidth * 0.55)
  let inhoud = if w > breedte { scale(breedte / w * 100%, reflow: true, content) } else { content }
  let kolom = breedte + 1em.to-absolute()

  let fig = std-figure(inhoud, caption: caption, kind: if content.func() == table { table } else { auto })
  let boxed = box(if label != none [#fig #label] else { fig }, width: kolom, inset: (
    left: if align == right { 1em } else { 0pt },
    right: if align == left { 1em } else { 0pt },
    bottom: 0.5em,
  ))
  // Expliciete kolommen: met `auto` knijpt Typst een brede figuur samen tot de helft
  // van de kolom, waarna ze over de tekst of de marge valt.
  wrap-content(boxed, _nummer-lijsten(body), align: align, column-gutter: 0.5em,
    columns: if align == left { (kolom, 1fr) } else { (1fr, kolom) })
}

// --- Kleuren ---
// Een kleur heeft een vaste betekenis: blauw = structuur (nummers, links, theorie,
// formules), teal = concept, groen = oefening, amber = let op, grijs = voorbeeld.
// Elke tekstkleur haalt een contrast van minstens 4,5:1 op wit.
#let schoolBlue = rgb("#1f5fa8")
#let schoolLink = schoolBlue
#let schoolRed = rgb(180, 40, 40)
#let schoolGreen = rgb(39, 174, 96)
#let schoolOrange = rgb(230, 126, 34)
#let schoolTeal = rgb(0, 150, 136)
#let schoolGray = rgb(100, 100, 100)
#let deepblue = rgb(41, 128, 185)

#let calloutTeal = rgb("#0b7285")
#let calloutGreen = rgb("#1e7a43")
#let calloutAmber = rgb("#a85504")
#let calloutGray = rgb("#566270")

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
#let codeText = rgb(8, 8, 8) // gewone code
#let codeComment = rgb(140, 140, 140) // commentaar (IntelliJ #8C8C8C)

// Titel van het hoofdstuk waar we in zitten. Wordt gezet door de level-1
// heading rule en gelezen door frm(), zodat het formularium per hoofdstuk kan
// groeperen. Bewust via state en niet via query()/counter().at(): state volgt
// documentvolgorde en is niet layout-afhankelijk, terwijl een introspectie-
// query binnen frm de paginering laat terugkoppelen op de inhoud.
#let _current_chapter = state("school-current-chapter", none)

// Doet niets meer: dit is de standaard in project(). Blijft voor oude aanroepen.
#let booktabs-tabellen(body) = body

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
    margin: (left: schoolMarginLeft, right: schoolMarginRight, top: 2.1cm, bottom: 1.7cm),
    numbering: "1",
    // Paginanummer staat in de header (zoals school-macros.sty). `footer: none`
    // onderdrukt de tweede, dubbele weergave onderaan; `numbering` blijft nodig
    // zodat de inhoudsopgave en verwijzingen paginanummers kunnen tonen.
    footer: none,
    header: context {
      let page_num = counter(page).get().first()
      if page_num > 1 {
        set text(size: 8.5pt, font: schoolFont, fill: luma(95))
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
          columns: (1fr, auto),
          last_header, text(weight: "semibold", fill: luma(30))[#page_num],
        )
      }
    },
  )

  // Typography: Fira Sans (body & headers) + Fira Math + Fira Code
  // Loaded from project fonts/ directory
  set text(font: ("Fira Sans", "Liberation Sans"), lang: "nl", size: 10pt)
  show math.equation: set text(font: ("Fira Math", "New Computer Modern Math"))
  // Formules licht vergroot (+8%), gelijk aan \DeclareMathSizes in school-macros.sty.
  show math.equation: set text(size: 1.08em)
  // Breuken in een zin staan op één lijn, (a + b)/c, zodat ze niet over de buurregels lopen
  // en haakjes rond een index niet meegroeien.
  show math.equation.where(block: false): set math.frac(style: "horizontal")
  show math.equation.where(block: false): set math.lr(size: 1em)
  // Een vrijstaande formule zonder nummer die breder is dan de kolom, wordt verkleind.
  show math.equation.where(block: true, numbering: none): it => {
    if _meetbaar(it.body) { _pas(it) } else { it }
  }
  // Ruime regelafstand (0.68em ~ 138-140% bij 10pt Fira Sans) voor comfortabel
  // lezen over de volle A4-breedte, met duidelijke alinea-scheiding (1.1em).
  set par(leading: 0.68em, first-line-indent: 0pt, spacing: 1.1em, justify: true)
  // "1.1" zonder sluitpunt, gelijk aan \thesection in school-macros.sty.
  // Stond op "1.1.", waardoor Typst "3." / "3.1." zette en LaTeX "3" / "3.1".
  set heading(numbering: "1.1")

  show raw: set text(font: ("Fira Code", "Liberation Mono"), size: 1em)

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

  // Een afbeelding met een vaste breedte die niet in haar kolom, cel of kader past,
  // wordt verkleind. Zo loopt ze nooit van het blad en overlappen buren niet.
  show image: it => {
    let w = if type(it.width) == relative { it.width.length } else if type(it.width) == length { it.width } else { 0pt }
    if w.em == 0 and w > 4cm {
      layout(size => if w > size.width + 0.5pt { scale(size.width / w * 100%, reflow: true, it) } else { it })
    } else { it }
  }

  // Caption styling: klein Fira Sans, alleen het label semibold (spiegelt
  // \captionsetup{font={small,sf}, labelfont=bf} in school-macros.sty)
  show std-figure.caption: set par(justify: false)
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
  // Lange woorden breken af in plaats van uit een smalle kolom te lopen.
  show table: set text(hyphenate: true)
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
  show table: it => {
    // Kolommen met vaste maten die samen te breed zijn: tabel verkleinen.
    let vast = type(it.columns) == array and it.columns.all(k => type(k) == length)
    let t = block(
      breakable: true,
      stroke: if it.stroke == none { none } else { (bottom: 0.75pt + luma(110)) },
      it,
    )
    block(above: 0.85em, below: 0.85em, breakable: true, align(center,
      if vast and it.columns.sum(default: 0pt).to-absolute() > schoolTextWidth { _pas(t) } else { t }))
  }
  // Een figuur breekt normaal niet over twee pagina's. Een tabel die hoger is dan een
  // pagina moet dat wel, anders schuiven de onderste rijen over elkaar.
  show std-figure.where(kind: table): it => context {
    let hoog = measure(it.body, width: schoolTextWidth).height > 22cm
    set block(breakable: true) if hoog
    it
  }

  // Titels: geen lijnen, wel duidelijke sprongen in grootte. Het nummer hangt
  // rechts uitgelijnd in de linkermarge, zodat titel en tekst op dezelfde lijn
  // beginnen. `above`/`below` op het block klapt in bovenaan een pagina.
  show heading: set text(font: schoolFont, weight: "bold", hyphenate: false)
  show heading: set par(justify: false, leading: 0.5em)
  let kop(it, size, above, below, weight: "bold", gap: 9pt) = {
    let hang = schoolMarginLeft - 0.4cm
    block(above: above, below: below, breakable: false, sticky: true, {
      set text(size: size, weight: weight)
      if it.numbering != none {
        h(-hang)
        box(width: hang - gap, align(right, text(fill: schoolBlue, counter(heading).display(it.numbering))))
        h(gap)
      }
      it.body
    })
  }

  show heading.where(level: 1): it => {
    // Figuurtellers herbeginnen per hoofdstuk
    counter(std-figure.where(kind: image)).update(0)
    counter(std-figure.where(kind: table)).update(0)
    counter(std-figure.where(kind: raw)).update(0)
    _current_chapter.update(it.body)
    kop(it, 20pt, 34pt, 14pt, gap: 11pt)
  }
  show heading.where(level: 2): it => kop(it, 13.5pt, 24pt, 10pt)
  show heading.where(level: 3): it => kop(it, 11pt, 17pt, 8pt)
  show heading.where(level: 4): it => kop(it, 10pt, 14pt, 6pt, weight: "semibold")

  // Title Page
  if not short_title {
    // Links uitgelijnd, op dezelfde lijn als de tekst en de titels verderop.
    {
      set text(font: schoolFont)
      set par(justify: false, leading: 0.45em)
      v(3fr)
      text(size: 30pt, weight: "bold")[#title]
      v(0.45cm)
      line(length: 2.2cm, stroke: 2.5pt + schoolBlue)
      v(0.45cm)
      text(size: 13pt, fill: luma(70))[#course]
      v(1.1cm)
      text(size: 11pt)[#(if type(authors) == str { (authors,) } else { authors }).join(", ")]
      linebreak()
      text(size: 11pt, fill: luma(90))[#academic_year]
      v(5fr)
      image("assets/Ku Leuven logo.png", width: 4.6cm)
      v(0.2cm)
      text(size: 9pt, fill: luma(90))[Faculteit Industriële Ingenieurswetenschappen]
    }
    pagebreak()
  } else {
    // Compacte kop voor korte documenten (short_title: true)
    block(width: 100%, below: 1.6em, {
      set par(justify: false, leading: 0.45em, spacing: 0.7em)
      grid(
        columns: (1fr, auto),
        column-gutter: 1.5em,
        align: (left + horizon, right + horizon),
        {
          text(size: 20pt, weight: "bold")[#title]
          parbreak()
          text(size: 11pt, fill: luma(70))[#course]
          parbreak()
          text(size: 9.5pt, fill: luma(90))[#authors.join(", ")#if academic_year != "" [ · #academic_year]]
        },
        image("assets/Ku Leuven logo.png", width: 80pt),
      )
      v(0.7em)
      line(length: 2.2cm, stroke: 2.5pt + schoolBlue)
    })
  }

  if show_disclaimer {
    // Disclaimer / Intro
    block(
      width: 100%,
      fill: luma(250),
      inset: 12pt,
      stroke: (left: 2pt + schoolBlue),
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
      set outline.entry(fill: text(fill: luma(170), repeat[.#h(4pt)]))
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
// --- Kaders ---
// Lichte vulling, balk van 2pt links en een kopregel met het type in kleine
// kapitalen en daarachter de titel. Het type staat er dus ook in zwart-wit.
// Is er geen eigen titel, of begint die al met het type ("Oefening 3"), dan
// valt het typelabel weg: twee keer hetzelfde woord zegt niets.
#let schoolbox(title, color, kind: none, bg: none, body) = {
  let titel-tekst = if type(title) == str { lower(title) } else { "" }
  let toon-type = kind != none and title != none and title != "" and not titel-tekst.starts-with(lower(kind))
  block(width: 100%, breakable: true, above: 1.3em, below: 1.3em,
    fill: if bg == none { color.lighten(94%) } else { bg },
    stroke: (left: 2pt + color),
    inset: (left: 11pt, right: 11pt, y: 9pt), {
      if title != none and title != "" {
        block(sticky: true, below: 0.95em, {
          set par(justify: false)
          if toon-type {
            text(size: 7.5pt, weight: "semibold", tracking: 0.07em, fill: color, upper(kind))
            h(0.75em)
          }
          text(weight: "bold", fill: if toon-type { luma(20) } else { color })[#title]
        })
      }
      body
    })
}

#let theorie(title: "Theorie", body) = schoolbox(title, schoolBlue, kind: "Theorie", body)
#let theorem(title: "Theorem", body) = schoolbox(title, schoolBlue, kind: "Theorem", body)
#let form(title: "Formule", body) = schoolbox(title, schoolBlue, kind: "Formule", body)
#let concept(title: "Concept", body) = schoolbox(title, calloutTeal, kind: "Concept", body)
#let voorbeeld(title: "Voorbeeld", body) = schoolbox(title, calloutGray, kind: "Voorbeeld", body)
#let waarschuwing(title: "Let op", body) = schoolbox(title, calloutAmber, kind: "Let op", body)
// Oefening en oplossing op wit, zodat figuren met een witte achtergrond niet als
// losse rechthoek in het kader staan.
#let oefening(title: "Oefening", body) = schoolbox(title, calloutGreen, kind: "Oefening", bg: white, body)
#let oplossing(title: "Oplossing", body) = schoolbox(title, calloutGreen, kind: "Oplossing", bg: white, body)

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

// frm: formule op een lichte blauwe band, komt ook in het formularium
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
  block(width: 100%, breakable: false, above: 1.3em, below: 1.3em, {
    block(width: 100%, fill: schoolBlue.lighten(93%), inset: (x: 11pt, top: 8pt, bottom: 10pt), below: 0.65em, {
      block(below: 0.7em, text(size: 9pt, weight: "bold", fill: schoolBlue)[#title])
      align(center, _pas-formule(_as-display(formula)))
    })
    pad(x: 11pt, description) // zelfde grootte en kleur als gewone tekst: hier staat vaak examenstof
  })
}

// Hoofdstuktitel in het formularium.
#let _formularium_divider(title) = block(above: 1.5em, below: 0.7em, sticky: true,
  text(size: 11pt, weight: "bold", fill: schoolBlue)[#title])

// Een rij van het formularium: titel en uitleg links, formule rechts. Past de
// formule niet in de rechterhelft (of staat het formularium in twee kolommen),
// dan komt ze ertussen. De breedte hangt alleen af van de formule en de kolom,
// niet van de plaats op de pagina, dus de layout blijft convergeren.
#let _formularium_card(entry, page) = {
  let pagina = link(label("frm-" + str(entry.idx)), text(size: 7.5pt, fill: luma(110))[p. #page])
  let titel = text(size: 9.5pt, weight: "semibold")[#entry.title]
  let uitleg = text(size: 9.5pt, entry.description)
  block(width: 100%, breakable: false, above: 0pt, below: 0pt, inset: (y: 7pt), stroke: (top: 0.35pt + luma(215)), {
    set par(justify: false, leading: 0.55em, spacing: 0.7em)
    show link: set text(fill: luma(110))
    show underline: it => it.body
    layout(size => {
      let formule = _as-display(entry.formula)
      let past = size.width > 10cm and _meetbaar(entry.formula) and measure(entry.formula).width < size.width * 0.46
      if past {
        grid(columns: (46%, 1fr, auto), column-gutter: 8pt, align: (left + top, center + horizon, right + top),
          [#titel \ #uitleg], formule, pagina)
      } else {
        grid(columns: (1fr, auto), column-gutter: 8pt, titel, pagina)
        block(above: 0.8em, below: 0.8em, width: 100%, align(center, _pas-formule(formule)))
        uitleg
      }
    })
  })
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
// Blauw label met icoon, daarna gewone tekst. Geen kader: er staan er vaak veel.
#let examenbox(body) = block(width: 100%, above: 1.25em, below: 1.25em, grid(
  columns: (auto, 1fr),
  column-gutter: 7pt,
  text(fill: schoolBlue, size: 8.5pt, ic-exam),
  {
    text(fill: schoolBlue, size: 7.5pt, weight: "bold", tracking: 0.07em)[EXAMENTIP]
    h(0.75em)
    body
  },
))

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

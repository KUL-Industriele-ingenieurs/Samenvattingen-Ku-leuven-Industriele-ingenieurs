#import "../../../school-template.typ": *

// Alleen hoofdstukken en secties in de inhoudsopgave, zodat ze op één pagina past.
#set outline(depth: 2)

#show: project.with(
  title: "Functional Safety Samenvatting",
  course: "Aspects of Machine Design",
  authors: ("Ruben Ryckaert",),
  academic_year: "2026-2027",
  outline_spacing: 0.62em,
)

#include "0.Inleiding.typ"
#include "1.Normen-en-CE.typ"
#include "2.EN-12100.typ"
#include "3.EN-13849.typ"
#include "4.Architecturen-en-masking.typ"
#include "5.Drive-functions.typ"
#include "6.Learning-outcomes.typ"
#include "7.Examenvragen.typ"

#import "../../school-template.typ": *

#show: project.with(
  title: "Filosofie Samenvatting",
  course: "Ingenieur en duurzaamheid: Filosofie",
  authors: ("Ruben Ryckaert",),
  academic_year: "2026-2027",
  outline_spacing: 0.5em,
)

// ============================================================================
//                           CHAPTER INCLUDES
// ============================================================================
// Eén #include per hoofdstuk. Typst compileert alles altijd mee.
// Wil je een hoofdstuk tijdelijk weglaten? Zet de #include-lijn in commentaar.

#include "1.Introductie.typ"
#include "2.Duurzaamheid.typ"
#include "3.Verbetering.typ"
#include "4.AI en Ethiek.typ"
#include "5.Wetenschap en pseudowetenschap.typ"
#include "Examenvragen.typ"



// ----------------------------- AFSLUITING ------------------------------------


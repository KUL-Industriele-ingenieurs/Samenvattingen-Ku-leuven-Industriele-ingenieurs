#import "../../../school-template.typ": *

= Learning outcomes <ch:learning-outcomes>

Dit zijn de 16 mogelijke examenvragen. Overloop ze als je alles gestudeerd hebt. Kun je een vraag niet beantwoorden zonder de tekst, met een eigen voorbeeld erbij, herlees dan de sectie ernaast.

#table(
  columns: (auto, 1fr, 5.2cm),
  align: left,
  table.header([*Nr.*], [*Je kunt uitleggen*], [*Sectie*]),
  [1], [Rol van standards en directives, update van een standard, type A/B/C, harmonized standard], [@sec:standards-directives, @sec:hierarchie],
  [2], [CE marking, Declaration of Conformity en de 6 stappen], [@sec:ce-stappen, @sec:technical-file],
  [3], [Wanneer een Notified Body wel of niet nodig is], [@sec:nobo],
  [4], [Technical file: wat, waarom, wanneer en enkele voorbeelden], [@sec:technical-file],
  [5], [Procedure van EN 12100 en link met de Machinery Regulation], [@sec:en12100-procedure],
  [6], [Risk graph vergelijken met Fine and Kinney], [@sec:risk-estimation, @sec:plr],
  [7], [Risk reduction: 1, 2a, 2b, 3, "consider but reject" en "exhausted", en een voorbeelddocument uit EN 14121 lezen], [@sec:risk-reduction, @sec:hazards, @sec:examen-risk],
  [8], [Waarmee je rekening houdt om hazards te identificeren], [@sec:hazards],
  [9], [Twee redenen om risk assessment vroeg te doen], [@sec:vroeg],
  [10], [Link tussen EN 12100 en EN 13849], [@sec:link-12100],
  [11], [Overzicht en stappen van EN 13849], [@sec:procedure-13849],
  [12], [PL (performance level), SIL (safety integrity level), PFH#sub[D] (average frequency of a dangerous failure per hour), DC (diagnostic coverage), CCF (common cause failure), B#sub[10D] (cycli tot 10 % gevaarlijk faalt), T#sub[10D] (tijd tot 10 % gevaarlijk faalt), MTTF#sub[D] (mean time to dangerous failure) en de design guide], [@sec:begrippen, @sec:pijlers, @sec:design-guide, @sec:dc-ccf, @sec:mttfd, @sec:data],
  [13], [MTTF#sub[D] (mean time to dangerous failure) bepalen en de grafiek uitleggen], [@sec:mttfd, @sec:data],
  [14], [Stop categories, SS1 (Safe Stop 1), SS2 (Safe Stop 2), SOS (Safe Operating Stop) en de iconen van drive functions], [@sec:stop-categories, @sec:ss1-ss2, @sec:iconen],
  [15], [E-stop architecturen, single/dual channel, fault masking, OSSD (output signal switching device) en zoning], [@sec:categorieen, @sec:fault-masking],
  [16], [Fixed, limited en full variability, en waarom dat telt voor safety (valideren)], [@sec:software],
)

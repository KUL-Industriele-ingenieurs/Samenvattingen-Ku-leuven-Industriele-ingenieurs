# Machine Learning — Samenvatting

## Temporary Margin Date Markings (Remove in February 2026)

`Machine_Learning_Samenvatting.tex` currently marks recently added exam items (from the full slide/notes audit) with an unobtrusive left-margin date pill (`\newtag`, showing `24/12`) so students already studying an earlier version can quickly spot what was added.

**Cleanup reminder (February 2026):** After the January exam period, these markings can be removed:
1. Remove the `\newdate`, `\newtagbadge`, and `\newtag` definitions plus the *Update note* paragraph in the `abstract` of `Machine_Learning_Samenvatting.tex`
2. Strip all `\newtag` occurrences from `Machine_Learning_Samenvatting.tex`.
3. Recompile `Machine_Learning_Samenvatting.pdf` and delete this note.

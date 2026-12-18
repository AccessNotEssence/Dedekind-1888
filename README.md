# Was sind und was sollen die Zahlen? (Dedekind, 1888)

Entry-by-entry bilingual source edition and polyglot formalization of Richard Dedekind's 1888 foundational monograph *Was sind und was sollen die Zahlen?* across all 172 numbered entries (`001`–`172`, organized into `§1`–`§14`).

## Architecture: German–English + 1 Spine + 2 Guest Languages

Each slice of entries combines:
- **Verbatim 1888 German Source**: Transcribed directly by visual inspection of the 1918 fourth unchanged reprint (*Vierte unveränderte Auflage*, Vieweg, Braunschweig); see [SOURCES.md](SOURCES.md) for bibliographic provenance and digitization details, and [METHODOLOGY.md](METHODOLOGY.md) for the semiotic and formalization framework.
- **Concise Technical English Rendering**: Newly prepared direct translations aligned entry-by-entry with Dedekind's original definitions (*Erklärungen*) and theorems (*Sätze*).
- **1 Continuous Formal Spine (`Arend`)**: Every entry from `001` through `172` is formalized in Arend (homotopy type theory with proof-irrelevant propositions) so definitions and theorem dependencies remain unbroken across all 14 sections.
- **2 Rotating Guest Languages per Slice**: Chosen from `Lean 4`, `Cubical Agda`, `Rocq 9.1`, `TLA+`, and `OpenQASM` to match the mathematical character of each slice without custom axioms, `sorry`, or `admit`.

## Current Progress

- **Completed Entries**: `4 / 172`
  - `§1` [entries/001-004.md](entries/001-004.md) (`001`–`004`: *Ding*, *System*, *Theil*, reflexivity A ⊆ A) — Spine: `Arend` | Guests: `Lean 4`, `TLA+`

## Historical Prefaces (*Vorworte*)

- **First Edition (*Vorwort zur ersten Auflage*, 1888)**: Presents arithmetic as an immediate outgrowth of pure laws of thought, constructing natural numbers solely from systems (*Systeme*) and mappings (*Abbildungen*) without presupposing spatial or temporal intuition.
- **Second Edition (*Vorwort zur zweiten Auflage*, 1893)**: Leaves the 1888 text unaltered and notes the close independent convergence with Gottlob Frege's *Grundlagen der Arithmetik* (1884) and *Grundgesetze der Arithmetik* (1893), particularly between Frege's ancestral relation and Dedekind's chains (*Ketten*).
- **Third Edition (*Vorwort zur dritten Auflage*, 1911)**: Acknowledges the set-theoretic antinomies debated since the turn of the century while reaffirming Dedekind's confidence in the internal rigor of his purely logical foundation of number (reprinted unchanged in the 1918 fourth edition).

## Overview of the 14 Sections (`§1`–`§14`)

| Section | 1888 Original German Title | Topic Overview | Approximate Entries |
| :--- | :--- | :--- | :--- |
| §1 | Systeme von Elementen | Objects, systems, extensionality, parts (subsets), union / intersection (*Gemeinheit*) | 1 – ~20 |
| §2 | Abbildung eines Systems | Maps φ, images φ(A), composition, and identity map | ~21 – ~25 |
| §3 | Ähnlichkeit einer Abbildung. Ähnliche Systeme. | Injections and similar systems (early notion of equinumerosity) | ~26 – ~35 |
| §4 | Abbildung eines Systems in sich selbst. | Self-maps, chains (*Kette*), and minimal closed chain A₀ | ~36 – ~63 |
| §5 | Das Endliche und Unendliche. | Dedekind-infinite systems and entry 66 infinite-system argument | ~64 – ~70 |
| §6 | Einfach unendliche Systeme. Reihe der natürlichen Zahlen. | Simply infinite systems, natural numbers ℕ, and mathematical induction | ~71 – ~80 |
| §7 | Größere und kleinere Zahlen. | Total order defined via chain inclusion | ~81 – ~95 |
| §8 | Endliche und unendliche Theile der Zahlenreihe. | Initial finite segments Zₙ, well-ordering, and extrema properties | ~96 – ~124 |
| §9 | Definition einer Abbildung durch Induktion. | Entry 126 recursion theorem (existence and uniqueness) | ~125 – ~131 |
| §10 | Die Classe der einfach unendlichen Systeme. | Uniqueness of simply infinite systems up to isomorphism | ~132 – ~134 |
| §11 | Addition der Zahlen. | Recursive addition and arithmetic laws | ~135 – ~146 |
| §12 | Multiplication der Zahlen. | Recursive multiplication and distributivity | ~147 – ~154 |
| §13 | Potenzirung der Zahlen. | Recursive exponentiation and index laws | ~155 – ~158 |
| §14 | Anzahl der Elemente eines endlichen Systems. | Finite cardinality and counting via Zₙ | ~159 – 172 |

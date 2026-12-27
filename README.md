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

## Entry 002 — System

Dedekind's Entry `002` introduces *System* (collection of elements), extensional equality `S = T`, single-element systems, and the explicit exclusion of the empty system (full context in [entries/001-004.md](entries/001-004.md)).

<details>
<summary><strong>1888 German Original &amp; Technical English Rendering (Entry 002)</strong></summary>

**German (1888 / 1918 Print, pp. 1–2)**

> 2. Es kommt sehr häufig vor, daß verschiedene Dinge a, b, c ... aus irgend einer Veranlassung unter einem gemeinsamen Gesichtspuncte aufgefaßt, im Geiste zusammengestellt werden, und man sagt dann, daß sie ein *System* S bilden; man nennt die Dinge a, b, c ... die *Elemente* des Systems S, sie sind *enthalten* in S; umgekehrt *besteht* S aus diesen Elementen. Ein solches System S (oder ein Inbegriff, eine Mannigfaltigkeit, eine Gesammtheit) ist als Gegenstand unseres Denkens ebenfalls ein Ding (1); es ist vollständig bestimmt, wenn von jedem Ding bestimmt ist, ob es Element von S ist oder nicht <sup>*)</sup>. Das System S ist daher dasselbe wie das System T, in Zeichen S = T, wenn jedes Element von S auch Element von T, und jedes Element von T auch Element von S ist. Für die Gleichförmigkeit der Ausdrucksweise ist es vortheilhaft, auch den besonderen Fall zuzulassen, daß ein System S aus einem einzigen (aus einem und nur einem) Element a besteht, d. h. daß das Ding a Element von S, aber jedes von a verschiedene Ding kein Element von S ist. Dagegen wollen wir das leere System, welches gar kein Element enthält, aus gewissen Gründen hier ganz ausschließen, obwohl es für andere Untersuchungen bequem sein kann, ein solches zu erdichten.
>
> <sup>*)</sup> Auf welche Weise diese Bestimmtheit zu Stande kommt, und ob wir einen Weg kennen, um hierüber zu entscheiden, ist für alles Folgende gänzlich gleichgültig; die zu entwickelnden allgemeinen Gesetze hängen davon gar nicht ab, sie gelten unter allen Umständen. Ich erwähne dies ausdrücklich, weil Herr *Kronecker* vor Kurzem (im Band 99 des Journals für Mathematik, S. 334 bis 336) der freien Begriffsbildung in der Mathematik gewisse Beschränkungen hat auferlegen wollen, die ich nicht als berechtigt anerkenne; näher hierauf einzugehen erscheint aber erst dann geboten, wenn der ausgezeichnete Mathematiker seine Gründe für die Nothwendigkeit oder auch nur die Zweckmäßigkeit dieser Beschränkungen veröffentlicht haben wird.

**Concise Technical English**

> 2. It very frequently happens that distinct things a, b, c ... for some occasion are apprehended under a common viewpoint and mentally put together, and one then says that they form a *system* S; one calls the things a, b, c ... the *elements* of the system S, they are *contained* in S; conversely, S *consists* of these elements. Such a system S (or aggregate, manifold, totality) is, as an object of our thought, likewise a thing (1); it is completely determined when for every thing it is determined whether it is an element of S or not <sup>*)</sup>. The system S is therefore the same as the system T, in symbols S = T, when every element of S is also an element of T, and every element of T is also an element of S. For uniformity of expression it is advantageous also to admit the special case where a system S consists of a single (one and only one) element a, i.e. where the thing a is an element of S, while every thing distinct from a is not an element of S. By contrast, for certain reasons we shall here wholly exclude the empty system, which contains no element at all, although for other investigations it may be convenient to posit such a fiction.
>
> <sup>*)</sup> In what manner this determinateness comes about, and whether we know a method to decide upon it, is wholly immaterial for everything that follows; the general laws to be developed do not depend on this at all, and hold under all circumstances. I mention this expressly because Mr. *Kronecker* recently (in Vol. 99 of the *Journal für Mathematik*, pp. 334–336) sought to impose certain restrictions upon free concept-formation in mathematics which I do not recognize as justified; to enter into this more closely, however, appears called for only once the distinguished mathematician has published his reasons for the necessity or even the expediency of those restrictions.

</details>

<details>
<summary><strong>Core Formal Definitions — Arend (Spine) · Lean 4 (Guest 1) · TLA+ (Guest 2)</strong></summary>

**Spine — `Arend`** ([arend/S01_E001_004.ard](arend/S01_E001_004.ard))
```arend
\func System (D : \Set) => D -> \Prop

\func In {D : \Set} (x : D) (S : System D) : \Prop => S x

\func SysEq {D : \Set} (S T : System D) : \Prop =>
  \Pi (x : D) -> Iff (In x S) (In x T)

\func singleton {D : \Set} (a : D) : System D => \lam x => x = a

\record NonEmptySystem (D : \Set)
  | carrier : System D
  | nonEmpty : IsNonEmpty carrier
```

**Guest 1 — `Lean 4`** ([lean/S01_E001_004.lean](lean/S01_E001_004.lean))
```lean
def System (D : Type u) : Type u := D → Prop

def Mem {D : Type u} (x : D) (S : System D) : Prop := S x

theorem system_ext_iff {D : Type u} (S T : System D) :
    S = T ↔ (∀ x : D, Mem x S ↔ Mem x T) := by
  constructor
  · intro h x; subst h; exact Iff.rfl
  · intro h; funext x; exact propext (h x)

def Singleton {D : Type u} (a : D) : System D := fun x => x = a
```

**Guest 2 — `TLA+`** ([tla/S01_E001_004.tla](tla/S01_E001_004.tla))
```tla
Systems == (SUBSET Ding) \ {{}}

SysExtEq(S, T) == \A x \in Ding : (x \in S) <=> (x \in T)

Singleton(a) == {a}
```

</details>

## Historical Prefaces (*Vorworte*)

- **First Edition (*Vorwort zur ersten Auflage*, 1888)**: Presents arithmetic as an immediate outgrowth of pure laws of thought, constructing natural numbers solely from systems (*Systeme*) and mappings (*Abbildungen*) without presupposing spatial or temporal intuition.
- **Second Edition (*Vorwort zur zweiten Auflage*, 1893)**: Leaves the 1888 text unaltered and notes the close independent convergence with Gottlob Frege's *Grundlagen der Arithmetik* (1884) and *Grundgesetze der Arithmetik* (1893), particularly between Frege's ancestral relation and Dedekind's chains (*Ketten*).
- **Third Edition (*Vorwort zur dritten Auflage*, 1911)**: Acknowledges the set-theoretic antinomies debated since the turn of the century while reaffirming Dedekind's confidence in the internal rigor of his purely logical foundation of number (reprinted unchanged in the 1918 fourth edition).

## Overview of the 14 Sections (`§1`–`§14`)

| Section | 1888 Original German Title | Topic Overview | Approximate Entries | Formalizations |
| :--- | :--- | :--- | :--- | :--- |
| §1 | Systeme von Elementen | Objects, systems, extensionality, parts (subsets), union / intersection (*Gemeinheit*) | 1 – ~20 | [001–004](entries/001-004.md) ([Arend](arend/S01_E001_004.ard) · [Lean 4](lean/S01_E001_004.lean) · [TLA+](tla/S01_E001_004.tla)) |
| §2 | Abbildung eines Systems | Maps φ, images φ(A), composition, and identity map | ~21 – ~25 | — |
| §3 | Ähnlichkeit einer Abbildung. Ähnliche Systeme. | Injections and similar systems (early notion of equinumerosity) | ~26 – ~35 | — |
| §4 | Abbildung eines Systems in sich selbst. | Self-maps, chains (*Kette*), and minimal closed chain A₀ | ~36 – ~63 | — |
| §5 | Das Endliche und Unendliche. | Dedekind-infinite systems and entry 66 infinite-system argument | ~64 – ~70 | — |
| §6 | Einfach unendliche Systeme. Reihe der natürlichen Zahlen. | Simply infinite systems, natural numbers ℕ, and mathematical induction | ~71 – ~80 | — |
| §7 | Größere und kleinere Zahlen. | Total order defined via chain inclusion | ~81 – ~95 | — |
| §8 | Endliche und unendliche Theile der Zahlenreihe. | Initial finite segments Zₙ, well-ordering, and extrema properties | ~96 – ~124 | — |
| §9 | Definition einer Abbildung durch Induktion. | Entry 126 recursion theorem (existence and uniqueness) | ~125 – ~131 | — |
| §10 | Die Classe der einfach unendlichen Systeme. | Uniqueness of simply infinite systems up to isomorphism | ~132 – ~134 | — |
| §11 | Addition der Zahlen. | Recursive addition and arithmetic laws | ~135 – ~146 | — |
| §12 | Multiplication der Zahlen. | Recursive multiplication and distributivity | ~147 – ~154 | — |
| §13 | Potenzirung der Zahlen. | Recursive exponentiation and index laws | ~155 – ~158 | — |
| §14 | Anzahl der Elemente eines endlichen Systems. | Finite cardinality and counting via Zₙ | ~159 – 172 | — |

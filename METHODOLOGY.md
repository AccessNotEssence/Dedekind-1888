# Methodology: Semiotics, Cognition, and Formalization

While [SOURCES.md](SOURCES.md) documents the historical witness and archival provenance of this repository (the public-domain 1918 fourth unrevised edition), this file documents the epistemological, cognitive, and engineering principles guiding our entry-by-entry formalization of Richard Dedekind's *Was sind und was sollen die Zahlen?* (1888).

---

## 1. Multi-Register Convergence (Why Five Parallel Tracks?)

Each entry in this repository is maintained across parallel registers: **1888 German** (1918 Fraktur scan), **modern technical English**, **Arend** (as the continuous dependent-type spine), and **rotating guest provers** (such as Lean 4, TLA+, Cubical Agda, or Rocq).

In mathematical semiotics, **Raymond Duval** (1995, 2017) identifies a fundamental *cognitive paradox of mathematical access*: unlike physical objects, abstract mathematical entities (such as a *System*, a *Kette*, or the natural numbers ℕ) can never be perceived directly outside of symbolic representations. Human understanding therefore does not rely on an internal "semantic fidelity checker," but rather on **conversion across distinct semiotic representation registers**. When the same Dedekind proposition is translated across natural language, homotopy type theory, classical proof assistants, and finite set-theoretic model checking without contradiction, the invariant mathematical structure emerges at their intersection.

---

## 2. Embodied Intuition vs. Zero-Tolerance Formalism

Translating nineteenth-century prose into a modern proof assistant exposes two recurring layers of friction:

* **Implicit Container Metaphors (Lakoff & Núñez, 2000):** Dedekind's informal intuition treats a *System* as a conceptual container, occasionally blurring the boundary between an individual element `a` and the singleton system `{a}`, or using *Teil* to cover both membership (`∈`) and inclusion (`⊆`). In modern type theory and axiomatic set theory, these container boundaries must be made strictly explicit.
* **Loss of Pragmatic Repair (Grice, 1975):** Everyday natural language operates under the *Cooperative Principle*—human readers automatically repair omitted premises and contextual ambiguities. Proof assistants are completely decontextualized and zero-tolerant: every implicit assumption in Dedekind's prose must be surfaced as an explicit hypothesis or universe constraint before the typechecker accepts the term.

---

## 3. Non-Linear Structural Visualization (Planned Arend SVG Layer)

Human speech and writing are physically constrained to one-dimensional linear sequences—a stage **Willem Levelt** (1989) models as the *Articulator* flattening hierarchical thought into left-to-right output. While fluent readers automate this decoding for native languages via *neuronal recycling* (**Stanislas Dehaene**, 2009), linearizing deeply nested formal syntax (such as dependent products `Π` or path compositions) creates heavy working-memory overhead.

Historically, **Gottlob Frege's** *Begriffsschrift* (1879) already treated logic as a two-dimensional spatial structure rather than a flat string. To support intuitive symbol recognition across all 172 entries, this repository plans a declarative, JavaScript-free **Arend SVG animation layer** (introduced after §1 stabilizes). Rather than playing symbols left-to-right like a typewriter, each animation unfolds by logical structure: spawning outer shells, filling typed holes, and visually contracting homotopy paths.

---

## 4. Metamathematical Boundaries & Verification Discipline

Following **Alfred Tarski** (1933) and **Kurt Gödel** (1931), formalization separates the *object layer* (the 1918 scanned pages and Dedekind's informal ontology) from the *metalanguage* (machine-checked formal proofs). Once a formal system is expressive enough to capture Dedekind's arithmetic, pure syntactic manipulation can never exhaust all semantic truth. Within that boundary, this repository enforces strict local verification:

* **Zero placeholders:** No `sorry`, `admit`, or custom unproven axioms.
* **Schema-on-Read provenance:** Raw scanned page images serve as the immutable visual source of truth, bypassing corrupted legacy OCR layers.
* **Single source of truth:** All compiled formal files remain authoritative; human-readable overviews and visual layers are derived from verified code rather than hand-copied.

---

## References

* Dehaene, S. (2009). *Reading in the Brain: The New Science of How We Read*. Viking.
* Duval, R. (1995). *Sémiosis et pensée humaine: Registres sémiotiques et apprentissages intellectuels*. Peter Lang.
* Duval, R. (2017). *Understanding the Mathematical Way of Thinking: The Registers of Semiotic Representations*. Springer.
* Frege, G. (1879). *Begriffsschrift, eine der arithmetischen nachgebildete Formelsprache des reinen Denkens*. Louis Nebert.
* Gödel, K. (1931). Über formal unentscheidbare Sätze der Principia Mathematica und verwandter Systeme I. *Monatshefte für Mathematik und Physik*, 38, 173–198.
* Grice, H. P. (1975). Logic and Conversation. In P. Cole & J. L. Morgan (Eds.), *Syntax and Semantics, Vol. 3: Speech Acts* (pp. 41–58). Academic Press.
* Lakoff, G., & Núñez, R. E. (2000). *Where Mathematics Comes From: How the Embodied Mind Brings Mathematics into Being*. Basic Books.
* Levelt, W. J. M. (1989). *Speaking: From Intention to Articulation*. MIT Press.
* Tarski, A. (1933/1956). The Concept of Truth in Formalized Languages. In *Logic, Semantics, Metamathematics*. Oxford University Press.

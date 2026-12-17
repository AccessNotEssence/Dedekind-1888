/-
  Dedekind 1888, §1 Systeme von Elementen: Entries 001–004
  Guest formalization in Lean 4 (pure core Init, zero custom axioms, zero sorry).
-/

namespace Dedekind1888.S01

universe u

-- ============================================================================
-- Entry 001: Ding, identity, Leibniz agreement, and distinctness (verschieden)
-- ============================================================================

theorem ding_id_iff_leibniz {D : Type u} (a b : D) :
    a = b ↔ (∀ P : D → Prop, P a ↔ P b) := by
  constructor
  · intro h P
    subst h
    exact Iff.rfl
  · intro h
    exact (h (fun x => a = x)).mp rfl

theorem ding_eq_symm {D : Type u} {a b : D} (h : a = b) : b = a :=
  Eq.symm h

theorem ding_eq_trans {D : Type u} {a b c : D} (hab : a = b) (hbc : b = c) : a = c :=
  Eq.trans hab hbc

def Verschieden {D : Type u} (a b : D) : Prop := a ≠ b

theorem verschieden_symm {D : Type u} {a b : D} (h : Verschieden a b) : Verschieden b a :=
  Ne.symm h

theorem verschieden_iff_separating_prop {D : Type u} (a b : D) :
    Verschieden a b ↔ ∃ P : D → Prop, P a ∧ ¬ P b := by
  constructor
  · intro hne
    exact ⟨fun x => a = x, rfl, fun hab => hne hab⟩
  · rintro ⟨P, hpa, hnpb⟩ hab
    subst hab
    exact hnpb hpa

-- ============================================================================
-- Entry 002: System (living in Type u as a Ding), extensionality, singletons
-- ============================================================================

def System (D : Type u) : Type u := D → Prop

def Mem {D : Type u} (x : D) (S : System D) : Prop := S x

/-- Dedekind Entry 002: System equality S = T from shared elements,
    derived without custom axioms via Lean 4's built-in `funext` and `propext`. -/
theorem system_ext_iff {D : Type u} (S T : System D) :
    S = T ↔ (∀ x : D, Mem x S ↔ Mem x T) := by
  constructor
  · intro h x
    subst h
    exact Iff.rfl
  · intro h
    funext x
    exact propext (h x)

def Singleton {D : Type u} (a : D) : System D := fun x => x = a

theorem singleton_mem_self {D : Type u} (a : D) : Mem a (Singleton a) := rfl

theorem singleton_excludes_verschieden {D : Type u} {a x : D}
    (hne : Verschieden x a) : ¬ Mem x (Singleton a) := hne

def IsNonEmpty {D : Type u} (S : System D) : Prop := ∃ x : D, Mem x S

structure NonEmptySystem (D : Type u) : Type u where
  carrier : System D
  nonempty : IsNonEmpty carrier

def SingletonSystem {D : Type u} (a : D) : NonEmptySystem D :=
  ⟨Singleton a, ⟨a, rfl⟩⟩

-- ============================================================================
-- Entry 003: Theil (part / subset), Ganzes (whole), and s ∈ S vs {s} ⊆ S
-- ============================================================================

def Teil {D : Type u} (A S : System D) : Prop :=
  ∀ x : D, Mem x A → Mem x S

def Ganzes {D : Type u} (S A : System D) : Prop := Teil A S

/-- Typed bridge distinguishing elementhood `Mem s S` from singleton inclusion `Teil (Singleton s) S`. -/
theorem mem_iff_singleton_teil {D : Type u} (s : D) (S : System D) :
    Mem s S ↔ Teil (Singleton s) S := by
  constructor
  · intro hs x hxs
    rw [show x = s from hxs]
    exact hs
  · intro h
    exact h s rfl

-- ============================================================================
-- Entry 004: Satz (Zufolge 3 ist A Ʒ A)
-- ============================================================================

theorem satz_004_teil_refl {D : Type u} (A : System D) : Teil A A :=
  fun _ hx => hx

end Dedekind1888.S01

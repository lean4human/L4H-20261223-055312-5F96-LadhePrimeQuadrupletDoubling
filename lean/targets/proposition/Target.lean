import Mathlib.Data.Nat.Prime.Defs
import Mathlib.Data.Nat.Nth
import Mathlib.Data.Finset.Card

def quadStart (q : ℕ) : Prop :=
  Nat.Prime q ∧ Nat.Prime (q + 2) ∧ Nat.Prime (q + 6) ∧ Nat.Prime (q + 8)

open scoped Classical

noncomputable def quadWindow (p : ℕ) : Finset ℕ :=
  (Finset.range (2 * (p + 8))).filter (fun q => p + 8 < q ∧ quadStart q)

def wishpool_target_prop : Prop :=
  ∀ p : ℕ, quadStart p → 4 ≤ ((Finset.range p).filter quadStart).card →
    1 ≤ (quadWindow p).card

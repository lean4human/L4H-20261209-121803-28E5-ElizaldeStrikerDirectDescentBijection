import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Fin
import Mathlib.Logic.Equiv.Basic
import Mathlib.Order.Fin.Basic

universe u

/-- The order-preserving bijections from a poset to its chain of ranks. -/
abbrev ElizaldeStrikerDescent.Extension (P : Type u) [PartialOrder P] (n : ℕ) :=
  { rank : P ≃ Fin n // Monotone rank }

/-- A descent at Lean position `i` is a descent at position `i + 1` in the paper. -/
def ElizaldeStrikerDescent.descentPositions {P : Type u} [PartialOrder P] {n : ℕ}
    (labeling ext : ElizaldeStrikerDescent.Extension P n) : Finset (Fin (n - 1)) :=
  Finset.univ.filter fun i =>
    labeling.val (ext.val.symm ⟨i.val + 1, by omega⟩) <
      labeling.val (ext.val.symm ⟨i.val, by omega⟩)

/-- Elizalde–Striker, Problem 5.2. Supply a descent-count-preserving equivalence. -/
def wishpool_target_prop : Prop :=
  ∀ (P : Type u) [PartialOrder P] (n : ℕ)
    (ω ω' : ElizaldeStrikerDescent.Extension P n),
    ∃ Φ : ElizaldeStrikerDescent.Extension P n ≃ ElizaldeStrikerDescent.Extension P n,
      ∀ τ : ElizaldeStrikerDescent.Extension P n,
        (ElizaldeStrikerDescent.descentPositions ω' (Φ τ)).card =
          (ElizaldeStrikerDescent.descentPositions ω τ).card

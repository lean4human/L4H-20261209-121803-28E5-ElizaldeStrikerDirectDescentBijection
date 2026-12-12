-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.Permutation.ElizaldeStrikerDirectDescent

universe u

open D5.S3.Combinatorics.Permutation.ElizaldeStrikerDirectDescent

private def upstreamExtension {P : Type u} [PartialOrder P] {n : ℕ} :
    ElizaldeStrikerDescent.Extension P n ≃ Extension P n where
  toFun t := ⟨t.val, t.property⟩
  invFun t := ⟨t.rank, t.monotone⟩
  left_inv := by
    rintro ⟨rank, monotone⟩
    rfl
  right_inv := by
    rintro ⟨rank, monotone⟩
    rfl

/-- Evaluate the adjacent label crossings determined by the two given labelings. -/
private def directDescentBijection {P : Type u} [PartialOrder P] {n : ℕ}
    (ω ω' : ElizaldeStrikerDescent.Extension P n) :
    ElizaldeStrikerDescent.Extension P n ≃ ElizaldeStrikerDescent.Extension P n :=
  let e := upstreamExtension (P := P) (n := n)
  (e.trans (directBijection (e ω) (e ω'))).trans e.symm

theorem wishpool_solution : wishpool_target_prop := by
  intro P _ n ω ω'
  refine ⟨directDescentBijection ω ω', ?_⟩
  intro τ
  exact congrArg Finset.card
    (direct_transport (upstreamExtension ω) (upstreamExtension ω') (upstreamExtension τ)).1

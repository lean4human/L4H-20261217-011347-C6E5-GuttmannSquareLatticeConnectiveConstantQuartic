import Mathlib

open scoped BigOperators

/-- The position after t steps of a word in the four signed coordinate directions. -/
private def squareWalkVertex {n : ℕ} (word : Fin n → Fin 2 × Bool)
    (t : Fin (n + 1)) (j : Fin 2) : ℤ :=
  ∑ i : Fin n,
    if i.val < t.val ∧ (word i).1 = j then
      if (word i).2 then (1 : ℤ) else -1
    else 0

/-- Count words whose n + 1 successive positions, including the origin, are distinct. -/
private noncomputable def squareWalkCount (n : ℕ) : ℕ := by
  classical
  exact (Finset.univ.filter fun word : Fin n → Fin 2 × Bool =>
    Function.Injective (squareWalkVertex word)).card

/-- The conjectured limit is the positive root of Guttmann's quartic. -/
def wishpool_target_prop : Prop :=
  ∃ c : ℝ, 0 < c ∧ 13 * c ^ 4 - 7 * c ^ 2 - 581 = 0 ∧
    Filter.Tendsto
      (fun n : ℕ => Real.rpow (squareWalkCount (n + 1) : ℝ) (1 / ((n + 1 : ℕ) : ℝ)))
      Filter.atTop (nhds c)

import Mathlib

open scoped BigOperators
open Finset

noncomputable def BarryA188475Target.q : ℕ → ℚ
  | 0 => 0
  | 1 => 0
  | 2 => 1
  | n + 3 =>
      2 * BarryA188475Target.q (n + 2) + 2 * BarryA188475Target.q (n + 1) +
        ∑ k ∈ range n, (catalan (k + 1) : ℚ) * BarryA188475Target.q (n + 1 - k)
termination_by n => n
decreasing_by all_goals omega

noncomputable def BarryA188475Target.hankel (N : ℕ) : Matrix (Fin N) (Fin N) ℚ :=
  fun i j => BarryA188475Target.q (i.val + j.val + 2)

def wishpool_target_prop : Prop :=
  ∀ n : ℕ,
    (BarryA188475Target.hankel (n + 1)).det = 1 + 2 * ∑ k ∈ range (n + 1), (k : ℚ) ^ 2 ∧
    (BarryA188475Target.hankel (n + 1)).det = (2 * (n : ℚ) ^ 3 + 3 * (n : ℚ) ^ 2 + n + 3) / 3

-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.CatalanPowerHankel.BarryA188475

private theorem barry_q_eq (n : ℕ) : BarryA188475Target.q n = BarryA188475.q n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    rcases n with _ | _ | _ | n
    · simp only [BarryA188475Target.q, BarryA188475.q]
    · show BarryA188475Target.q 1 = BarryA188475.q 1
      simp only [BarryA188475Target.q, BarryA188475.q]
    · show BarryA188475Target.q 2 = BarryA188475.q 2
      simp only [BarryA188475Target.q, BarryA188475.q]
    · show BarryA188475Target.q (n + 3) = BarryA188475.q (n + 3)
      rw [BarryA188475Target.q, BarryA188475.q, ih (n + 2) (by omega), ih (n + 1) (by omega)]
      refine congrArg _ (Finset.sum_congr rfl fun k _ => ?_)
      rw [ih (n + 1 - k) (by omega)]

private theorem barry_hankel_eq (N : ℕ) :
    BarryA188475Target.hankel N = BarryA188475.hankel N := by
  funext i j
  exact barry_q_eq (i.val + j.val + 2)

theorem wishpool_solution : wishpool_target_prop := by
  intro n
  rw [barry_hankel_eq]
  exact BarryA188475.result n

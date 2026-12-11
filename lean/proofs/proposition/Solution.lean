-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.CatalanPowerHankel.BarryA188475

private theorem barry_q_eq (n : ℕ) : BarryA188475Target.q n = BarryA188475.q n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    rcases n with _ | _ | _ | n
    · simp only [BarryA188475Target.q, BarryA188475.q]
    · simp only [BarryA188475Target.q, BarryA188475.q]
    · simp only [BarryA188475Target.q, BarryA188475.q]
    · have h₂ := ih (n + 2) (by omega)
      have h₁ := ih (n + 1) (by omega)
      have htail (k : ℕ) := ih (n + 1 - k) (by omega)
      rw [BarryA188475Target.q, BarryA188475.q] <;> simp only [h₂, h₁, htail]

theorem wishpool_solution : wishpool_target_prop := by
  intro n
  simpa only [BarryA188475Target.hankel, BarryA188475.hankel, barry_q_eq]
    using BarryA188475.result n

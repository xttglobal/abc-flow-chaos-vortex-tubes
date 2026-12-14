/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.Finite
import Foundations.Entropy.FiniteEntropy

/-! Finite block entropy for stationary chains.

Parry, *Intrinsic Markov chains* (1964), p. 62, computes the finite
stationary edge entropy. The block identity below uses the unconditional
product identity for `negMulLog`, including every zero transition. -/
noncomputable section
open scoped BigOperators
open Finset
namespace Foundations.Entropy.Markov
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]
namespace Data
variable (D : Data I)

/-- The last coordinate of every finite stationary block has the stationary law. -/
theorem last_marginal_test (n : ℕ) (f : I → ℝ) :
    ∑ w, blockWeight D n w * f (w (Fin.last n)) = ∑ i, D.pi i * f i := by
  induction n with
  | zero =>
    rw [← (Equiv.funUnique (Fin 1) I).symm.sum_comp]
    simp only [blockWeight_zero]
    rfl
  | succ n ih =>
    rw [sum_words_prepend]
    have he (i : I) (w : Fin (n+1) → I) :
        prepend i w (Fin.last (n+1)) = w (Fin.last n) := by
      exact prepend_succ i w (Fin.last n)
    simp only [he, ← Finset.sum_mul, D.sum_prepend]
    exact ih

/-- The finite entropy attached to one transition from each stationary vertex. -/
def edgeEntropy : ℝ := ∑ i, D.pi i * entropy (rowLaw D.P D.hP D.hrow i)

theorem entropy_initialLaw : entropy D.initialLaw = ∑ i, Real.negMulLog (D.pi i) := by
  rw [entropy_eq_sum_of_support_subset _ univ (Finset.subset_univ _)]
  simp only [D.initialLaw_mass]

theorem entropy_blockLaw (n : ℕ) :
    entropy (D.blockLaw n) = ∑ w, Real.negMulLog (blockWeight D n w) := by
  rw [entropy_eq_sum_of_support_subset _ univ (Finset.subset_univ _)]
  simp only [D.blockLaw_mass]

theorem entropy_rowLaw (i : I) :
    entropy (rowLaw D.P D.hP D.hrow i) = ∑ j, Real.negMulLog (D.P i j) := by
  rw [entropy_eq_sum_of_support_subset _ univ (Finset.subset_univ _)]
  simp only [rowLaw_mass]

/-- Finite entropy increases by the stationary edge entropy at each appended vertex. -/
theorem entropy_blockLaw_succ (n : ℕ) :
    entropy (D.blockLaw (n+1)) = entropy (D.blockLaw n) + D.edgeEntropy := by
  rw [D.entropy_blockLaw, sum_words_append]
  simp_rw [D.blockWeight_append, Real.negMulLog_mul, Finset.sum_add_distrib,
    ← Finset.sum_mul, D.hrow, one_mul, ← Finset.mul_sum]
  rw [D.last_marginal_test n (fun i => ∑ j, Real.negMulLog (D.P i j))]
  rw [D.entropy_blockLaw]
  simp only [edgeEntropy, D.entropy_rowLaw]

/-- The entropy of a block with `n+1` vertices, with all zero-mass terms retained. -/
theorem block_entropy (n : ℕ) :
    entropy (D.blockLaw n) = entropy D.initialLaw + (n : ℝ) * D.edgeEntropy := by
  induction n with
  | zero =>
    simp only [Nat.cast_zero, zero_mul, add_zero, D.entropy_blockLaw,
      D.blockWeight_zero, D.entropy_initialLaw]
    rw [← (Equiv.funUnique (Fin 1) I).symm.sum_comp]
    rfl
  | succ n ih =>
    rw [D.entropy_blockLaw_succ, ih, Nat.cast_add, Nat.cast_one]
    ring

/-- The signed logarithmic expression remains valid on zero entries. -/
theorem edgeEntropy_eq_log_sum :
    D.edgeEntropy = -(∑ i, ∑ j, D.pi i * D.P i j * Real.log (D.P i j)) := by
  simp only [edgeEntropy, D.entropy_rowLaw, Real.negMulLog, Finset.mul_sum,
    mul_neg, ← mul_assoc, neg_mul, Finset.sum_neg_distrib]

end Data
end Foundations.Entropy.Markov

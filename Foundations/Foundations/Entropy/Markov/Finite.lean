/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.FiniteLaw

/-! Finite stationary chains and zero-safe endpoint marginalization.

The finite block formula and reversed transition are the stationary Markov
construction of Walters, *An Introduction to Ergodic Theory*, §1.1. -/

noncomputable section
set_option linter.unusedSectionVars false
open scoped BigOperators
open Finset
namespace Foundations.Entropy.Markov

variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]

/-- Numerical stationary data, with strictly positive stationary coordinates. -/
structure Data (I : Type*) [Fintype I] where
  P : I → I → ℝ
  pi : I → ℝ
  hP : ∀ i j, 0 ≤ P i j
  hrow : ∀ i, ∑ j, P i j = 1
  hpi : ∀ i, 0 < pi i
  hmass : ∑ i, pi i = 1
  hstat : ∀ j, ∑ i, pi i * P i j = pi j

/-- The transition of the stationary chain read in the opposite direction. -/
def reverse (P : I → I → ℝ) (pi : I → ℝ) (i j : I) : ℝ :=
  pi j * P j i / pi i

namespace Data
variable (D : Data I)

theorem P_le_one (i j : I) : D.P i j ≤ 1 := by
  rw [← D.hrow i]
  exact Finset.single_le_sum (fun k _ => D.hP i k) (mem_univ j)

theorem pi_le_one (i : I) : D.pi i ≤ 1 := by
  rw [← D.hmass]
  exact Finset.single_le_sum (fun k _ => (D.hpi k).le) (mem_univ i)

theorem reverse_nonneg (i j : I) : 0 ≤ reverse D.P D.pi i j :=
  div_nonneg (mul_nonneg (D.hpi j).le (D.hP j i)) (D.hpi i).le

theorem reverse_row_sum (i : I) : ∑ j, reverse D.P D.pi i j = 1 := by
  simp only [reverse, ← Finset.sum_div, D.hstat, div_self (ne_of_gt (D.hpi i))]

theorem reverse_balance (i j : I) :
    D.pi i * reverse D.P D.pi i j = D.pi j * D.P j i := by
  unfold reverse
  field_simp [(D.hpi i).ne']

theorem reverse_stationary (j : I) : ∑ i, D.pi i * reverse D.P D.pi i j = D.pi j := by
  simp_rw [D.reverse_balance]
  rw [← Finset.mul_sum, D.hrow, mul_one]

/-- Reversing preserves all numerical stationary-data requirements. -/
def reversed : Data I where
  P := reverse D.P D.pi
  pi := D.pi
  hP := D.reverse_nonneg
  hrow := D.reverse_row_sum
  hpi := D.hpi
  hmass := D.hmass
  hstat := D.reverse_stationary

end Data

/-- Append a vertex to a finite word. -/
def append {n : ℕ} (w : Fin (n+1) → I) (j : I) : Fin (n+2) → I := Fin.snoc w j
/-- Prepend a vertex to a finite word. -/
def prepend {n : ℕ} (i : I) (w : Fin (n+1) → I) : Fin (n+2) → I := Fin.cons i w
@[simp] theorem append_castSucc {n : ℕ} (w : Fin (n+1) → I) (j : I) (k : Fin (n+1)) :
    append w j k.castSucc = w k := Fin.snoc_castSucc _ _ _
@[simp] theorem append_last {n : ℕ} (w : Fin (n+1) → I) (j : I) :
    append w j (Fin.last (n+1)) = j := Fin.snoc_last _ _
@[simp] theorem prepend_zero {n : ℕ} (i : I) (w : Fin (n+1) → I) :
    prepend i w 0 = i := rfl
@[simp] theorem prepend_succ {n : ℕ} (i : I) (w : Fin (n+1) → I) (k : Fin (n+1)) :
    prepend i w k.succ = w k := Fin.cons_succ _ _ _

/-- Stationary weight of a word with `n` edges. -/
def blockWeight (D : Data I) (n : ℕ) (w : Fin (n+1) → I) : ℝ :=
  D.pi (w 0) * ∏ k : Fin n, D.P (w k.castSucc) (w k.succ)

namespace Data
variable (D : Data I)

theorem blockWeight_nonneg (n : ℕ) (w : Fin (n+1) → I) : 0 ≤ blockWeight D n w :=
  mul_nonneg (D.hpi _).le (Finset.prod_nonneg (fun _ _ => D.hP _ _))

@[simp] theorem blockWeight_zero (w : Fin 1 → I) : blockWeight D 0 w = D.pi (w 0) := by
  simp [blockWeight]

theorem blockWeight_append {n : ℕ} (w : Fin (n+1) → I) (j : I) :
    blockWeight D (n+1) (append w j) = blockWeight D n w * D.P (w (Fin.last n)) j := by
  unfold blockWeight
  rw [Fin.prod_univ_castSucc]
  have hz : append w j 0 = w 0 := append_castSucc w j 0
  simp only [← Fin.castSucc_succ, append_castSucc, Fin.succ_last, append_last, hz]
  rw [mul_assoc]

theorem blockWeight_prepend {n : ℕ} (i : I) (w : Fin (n+1) → I) :
    blockWeight D (n+1) (prepend i w) =
      D.pi i * D.P i (w 0) * ∏ k : Fin n, D.P (w k.castSucc) (w k.succ) := by
  unfold blockWeight
  rw [Fin.prod_univ_succ]
  simp only [prepend_zero, Fin.castSucc_zero, prepend_succ,
    ← Fin.succ_castSucc]
  rw [mul_assoc]

theorem sum_append {n : ℕ} (w : Fin (n+1) → I) :
    ∑ j, blockWeight D (n+1) (append w j) = blockWeight D n w := by
  simp_rw [D.blockWeight_append]
  rw [← Finset.mul_sum, D.hrow, mul_one]

theorem sum_prepend {n : ℕ} (w : Fin (n+1) → I) :
    ∑ i, blockWeight D (n+1) (prepend i w) = blockWeight D n w := by
  simp_rw [D.blockWeight_prepend]
  rw [← Finset.sum_mul, D.hstat]
  rfl

/-- Splitting the last vertex is a finite bijection, including zero-weight words. -/
theorem sum_words_append {n : ℕ} (f : (Fin (n+2) → I) → ℝ) :
    ∑ w, f w = ∑ w : Fin (n+1) → I, ∑ j, f (append w j) := by
  rw [← (Fin.snocEquiv (fun _ : Fin (n+2) => I)).sum_comp f,
    Fintype.sum_prod_type, Finset.sum_comm]
  rfl

/-- Splitting the first vertex is a finite bijection. -/
theorem sum_words_prepend {n : ℕ} (f : (Fin (n+2) → I) → ℝ) :
    ∑ w, f w = ∑ w : Fin (n+1) → I, ∑ i, f (prepend i w) := by
  rw [← (Fin.consEquiv (fun _ : Fin (n+2) => I)).sum_comp f,
    Fintype.sum_prod_type, Finset.sum_comm]
  rfl

theorem sum_blockWeight (n : ℕ) : ∑ w, blockWeight D n w = 1 := by
  induction n with
  | zero =>
    simp only [D.blockWeight_zero]
    rw [← (Equiv.funUnique (Fin 1) I).symm.sum_comp (fun w => D.pi (w 0))]
    exact D.hmass
  | succ n ih =>
    rw [sum_words_append]
    simp_rw [D.sum_append]
    exact ih

/-- The finite law of one initial stationary coordinate. -/
def initialLaw : FiniteLaw I :=
  FiniteLaw.ofWeights univ D.pi (fun i => (D.hpi i).le) D.hmass (by simp)

/-- The finite law of a block, before any infinite path construction. -/
def blockLaw (n : ℕ) : FiniteLaw (Fin (n+1) → I) :=
  FiniteLaw.ofWeights univ (blockWeight D n) (D.blockWeight_nonneg n)
    (D.sum_blockWeight n) (by simp)

@[simp] theorem initialLaw_mass (i : I) : D.initialLaw.mass i = D.pi i := by
  simp [initialLaw]
@[simp] theorem blockLaw_mass (n : ℕ) (w : Fin (n+1) → I) :
    (D.blockLaw n).mass w = blockWeight D n w := by simp [blockLaw]

/-- Appending and then forgetting the appended vertex preserves every finite observable. -/
theorem sum_init (n : ℕ) (f : (Fin (n+1) → I) → ℝ) :
    ∑ w, blockWeight D (n+1) w * f (Fin.init w) =
      ∑ w, blockWeight D n w * f w := by
  rw [sum_words_append]
  simp only [append, Fin.init_snoc]
  simp_rw [← Finset.sum_mul]
  change (∑ w, (∑ j, blockWeight D (n+1) (append w j)) * f w) = _
  simp only [D.sum_append]

/-- Prepending and then forgetting the first vertex preserves every finite observable. -/
theorem sum_tail (n : ℕ) (f : (Fin (n+1) → I) → ℝ) :
    ∑ w, blockWeight D (n+1) w * f (Fin.tail w) =
      ∑ w, blockWeight D n w * f w := by
  rw [sum_words_prepend]
  simp only [prepend, Fin.tail_cons]
  simp_rw [← Finset.sum_mul]
  change (∑ w, (∑ i, blockWeight D (n+1) (prepend i w)) * f w) = _
  simp only [D.sum_prepend]

end Data

set_option backward.isDefEq.respectTransparency false in
/-- Finite pushforward masses can be summed over the entire finite alphabet. -/
theorem mass_map_univ {A B : Type*} [Fintype A] [DecidableEq A] [DecidableEq B]
    (p : FiniteLaw A) (f : A → B) (b : B) :
    (p.map f).mass b = ∑ a, if f a = b then p.mass a else 0 := by
  rw [FiniteLaw.mass_map]
  calc
    _ = ∑ a ∈ p.support, if f a = b then p.mass a else 0 := by
      apply Finset.sum_congr rfl
      intro a _
      by_cases h : f a = b <;> simp [h]
    _ = _ := Finset.sum_subset (f := fun a => if f a = b then p.mass a else 0)
      (Finset.subset_univ p.support) (by
        intro a _ ha
        simp [(p.mass_eq_zero a).mpr ha])

namespace Data
variable (D : Data I)

@[simp] theorem blockLaw_map_init (n : ℕ) :
    (D.blockLaw (n+1)).map Fin.init = D.blockLaw n := by
  apply FiniteLaw.ext_mass
  intro w
  rw [mass_map_univ, D.blockLaw_mass]
  simp_rw [D.blockLaw_mass]
  have h := D.sum_init n (fun v => if v = w then 1 else 0)
  simpa only [mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true] using h

@[simp] theorem blockLaw_map_tail (n : ℕ) :
    (D.blockLaw (n+1)).map Fin.tail = D.blockLaw n := by
  apply FiniteLaw.ext_mass
  intro w
  rw [mass_map_univ, D.blockLaw_mass]
  simp_rw [D.blockLaw_mass]
  have h := D.sum_tail n (fun v => if v = w then 1 else 0)
  simpa only [mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true] using h

end Data

/-- A row law needs only a nonnegative stochastic transition table. -/
def rowLaw (R : I → I → ℝ) (hR : ∀ i j, 0 ≤ R i j)
    (hrow : ∀ i, ∑ j, R i j = 1) (i : I) : FiniteLaw I :=
  FiniteLaw.ofWeights univ (R i) (hR i) (hrow i) (by simp)

@[simp] theorem rowLaw_mass (R : I → I → ℝ) (hR hrow) (i j : I) :
    (rowLaw R hR hrow i).mass j = R i j := by simp [rowLaw]

end Foundations.Entropy.Markov

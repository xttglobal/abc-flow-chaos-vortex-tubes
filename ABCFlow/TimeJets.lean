/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.TimeTaylor

/-!
# Sound Taylor coefficient recurrences

Normalized derivatives turn the Leibniz rule into convolution. Applied to
the ABC ODE and to its sine and cosine coordinates, this gives a recurrence
using only addition, multiplication, division by positive integers and the
initial trigonometric values. Every formula refers to the actual flow.
-/

namespace ABCFlow.TimeJets

noncomputable def jet (n : ℕ) (f : ℝ → ℝ) (t : ℝ) : ℝ :=
  iteratedDeriv n f t / n.factorial

@[simp] theorem jet_zero (f : ℝ → ℝ) (t : ℝ) : jet 0 f t = f t := by simp [jet]

theorem jet_succ (n : ℕ) (f : ℝ → ℝ) (t : ℝ) :
    jet (n + 1) f t = jet n (deriv f) t / (n + 1) := by
  simp only [jet, iteratedDeriv_succ', Nat.factorial_succ, Nat.cast_mul, Nat.cast_add,
    Nat.cast_one]
  rw [mul_comm ((n : ℝ) + 1), div_mul_eq_div_div]

theorem jet_add (n : ℕ) {f g : ℝ → ℝ} {t : ℝ}
    (hf : ContDiffAt ℝ n f t) (hg : ContDiffAt ℝ n g t) :
    jet n (f + g) t = jet n f t + jet n g t := by
  simp only [jet, iteratedDeriv_add hf hg, add_div]

theorem jet_neg (n : ℕ) (f : ℝ → ℝ) (t : ℝ) : jet n (-f) t = -jet n f t := by
  simp [jet, iteratedDeriv_neg, neg_div]

/-- The exact convolution rule, with the binomial factors absorbed by
the factorial normalization. -/
theorem jet_mul (n : ℕ) {f g : ℝ → ℝ} {t : ℝ}
    (hf : ContDiffAt ℝ n f t) (hg : ContDiffAt ℝ n g t) :
    jet n (f * g) t = ∑ k ∈ Finset.range (n + 1), jet k f t * jet (n - k) g t := by
  simp only [jet, iteratedDeriv_mul hf hg, Finset.sum_div]
  apply Finset.sum_congr rfl
  intro k hk
  have he : (n.choose k : ℝ) * (k.factorial : ℝ) * ((n - k).factorial : ℝ) = n.factorial := by
    exact_mod_cast Nat.choose_mul_factorial_mul_factorial (Nat.le_of_lt_succ (Finset.mem_range.mp hk))
  have hn : (n.factorial : ℝ) ≠ 0 := by exact_mod_cast Nat.factorial_ne_zero n
  have hk' : (k.factorial : ℝ) ≠ 0 := by exact_mod_cast Nat.factorial_ne_zero k
  have hnk : ((n - k).factorial : ℝ) ≠ 0 := by exact_mod_cast Nat.factorial_ne_zero (n - k)
  field_simp
  linear_combination iteratedDeriv k f t * iteratedDeriv (n - k) g t * he

def sinIndex : Fin 3 → Fin 3 := ![2, 0, 1]
def cosIndex : Fin 3 → Fin 3 := ![1, 2, 0]

theorem field_coordinate (x : Space) (i : Fin 3) :
    field x i = Real.sin (x (sinIndex i)) + Real.cos (x (cosIndex i)) := by
  fin_cases i <;> rfl

noncomputable def sinJet (n : ℕ) (x : Space) (i : Fin 3) : ℝ :=
  jet n (fun t => Real.sin (coverFlow t x i)) 0

noncomputable def cosJet (n : ℕ) (x : Space) (i : Fin 3) : ℝ :=
  jet n (fun t => Real.cos (coverFlow t x i)) 0

noncomputable def velocityJet (n : ℕ) (x : Space) (i : Fin 3) : ℝ :=
  sinJet n x (sinIndex i) + cosJet n x (cosIndex i)

@[simp] theorem sinJet_zero (x : Space) (i : Fin 3) : sinJet 0 x i = Real.sin (x i) := by
  simp [sinJet]

@[simp] theorem cosJet_zero (x : Space) (i : Fin 3) : cosJet 0 x i = Real.cos (x i) := by
  simp [cosJet]

theorem velocityJet_eq (n : ℕ) (x : Space) (i : Fin 3) :
    velocityJet n x i = jet n (fun t => field (coverFlow t x) i) 0 := by
  simp only [field_coordinate]
  exact (jet_add n ((coverFlow_coordinate_contDiff x (sinIndex i) n).sin.contDiffAt)
    ((coverFlow_coordinate_contDiff x (cosIndex i) n).cos.contDiffAt)).symm

theorem position_recurrence (n : ℕ) (x : Space) (i : Fin 3) :
    TimeTaylor.coefficient (n + 1) x i = velocityJet n x i / (n + 1) := by
  change jet (n + 1) (fun t => coverFlow t x i) 0 = _
  rw [jet_succ]
  have hf : deriv (fun t => coverFlow t x i) = fun t => field (coverFlow t x) i :=
    funext fun t => (coverFlow_coordinate_hasDerivAt x t i).deriv
  rw [hf, ← velocityJet_eq]

/-- Sine coefficients use only previously indexed sine and cosine
coefficients, including the velocity convolution. -/
theorem sin_recurrence (n : ℕ) (x : Space) (i : Fin 3) :
    sinJet (n + 1) x i =
      (∑ k ∈ Finset.range (n + 1), cosJet k x i * velocityJet (n - k) x i) / (n + 1) := by
  unfold sinJet
  rw [jet_succ]
  have hf : deriv (fun t => Real.sin (coverFlow t x i)) =
      (fun t => Real.cos (coverFlow t x i)) * (fun t => field (coverFlow t x) i) := by
    funext t
    exact (coverFlow_coordinate_hasDerivAt x t i).sin.deriv
  rw [hf, jet_mul n (g := fun t => field (coverFlow t x) i)
    ((coverFlow_coordinate_contDiff x i n).cos.contDiffAt)
    (((ContinuousLinearMap.proj i : Space →L[ℝ] ℝ).contDiff.comp
      ((field_contDiff n).comp (coverFlow_time_contDiff x n))).contDiffAt)]
  simp only [cosJet, velocityJet_eq]

theorem cos_recurrence (n : ℕ) (x : Space) (i : Fin 3) :
    cosJet (n + 1) x i =
      -(∑ k ∈ Finset.range (n + 1), sinJet k x i * velocityJet (n - k) x i) / (n + 1) := by
  unfold cosJet
  rw [jet_succ]
  have hf : deriv (fun t => Real.cos (coverFlow t x i)) =
      -((fun t => Real.sin (coverFlow t x i)) * (fun t => field (coverFlow t x) i)) := by
    funext t
    simpa only [Pi.neg_apply, Pi.mul_apply, neg_mul] using
      (coverFlow_coordinate_hasDerivAt x t i).cos.deriv
  rw [hf, jet_neg, jet_mul n (g := fun t => field (coverFlow t x) i)
    ((coverFlow_coordinate_contDiff x i n).sin.contDiffAt)
    (((ContinuousLinearMap.proj i : Space →L[ℝ] ℝ).contDiff.comp
      ((field_contDiff n).comp (coverFlow_time_contDiff x n))).contDiffAt)]
  simp only [sinJet, velocityJet_eq]

end ABCFlow.TimeJets

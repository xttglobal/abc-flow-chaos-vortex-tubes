/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RealComplexMultilinear
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/-! Exact Cartesian conversion of the two polar exponential factors.
All norm estimates use the native maximum norm on the complex product. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Annular
open RealComplexMultilinear

def cartesianOfPair (W V : ℂ) : ℂ × ℂ := ((W+V)/2,(W-V)/(2*Complex.I))

theorem cartesianOfPair_coordinates (W V : ℂ) :
    (cartesianOfPair W V).1+Complex.I*(cartesianOfPair W V).2=W ∧
      (cartesianOfPair W V).1-Complex.I*(cartesianOfPair W V).2=V := by
  unfold cartesianOfPair
  constructor <;> field_simp <;> ring

theorem cartesianOfPair_real (w : ℂ) : cartesianOfPair w (star w)=realSlice w := by
  apply Prod.ext
  · apply Complex.ext <;> simp [cartesianOfPair, realSlice] <;> ring
  · change (w-star w)/(2*Complex.I)=(w.im : ℂ)
    apply (div_eq_iff (mul_ne_zero (by norm_num) Complex.I_ne_zero)).mpr
    apply Complex.ext <;> simp <;> ring

theorem cartesianOfPair_norm {W V : ℂ} {B : ℝ} (hW : ‖W‖≤B) (hV : ‖V‖≤B) :
    ‖cartesianOfPair W V‖≤B := by
  apply norm_prod_le_iff.mpr
  constructor
  · change ‖(W+V)/2‖≤B
    rw [norm_div, Complex.norm_two]
    exact (div_le_iff₀ (by norm_num : (0 : ℝ)<2)).mpr (by linarith [norm_add_le W V])
  · change ‖(W-V)/(2*Complex.I)‖≤B
    rw [norm_div, norm_mul, Complex.norm_two, Complex.norm_I, mul_one]
    exact (div_le_iff₀ (by norm_num : (0 : ℝ)<2)).mpr (by linarith [norm_sub_le W V])

def polarPlus (θ : ℂ) : ℂ := Complex.exp (θ*Complex.I)
def polarMinus (θ : ℂ) : ℂ := Complex.exp (-(θ*Complex.I))

theorem polar_factors_product (θ : ℂ) : polarPlus θ*polarMinus θ=1 := by
  rw [polarPlus, polarMinus, ← Complex.exp_add, add_neg_cancel, Complex.exp_zero]

theorem polar_factors_norm {θ : ℂ} {s : ℝ} (hθ : |θ.im|≤s) :
    ‖polarPlus θ‖≤Real.exp s ∧ ‖polarMinus θ‖≤Real.exp s := by
  have hh := abs_le.mp hθ
  constructor
  · rw [polarPlus, Complex.norm_exp]
    apply Real.exp_le_exp_of_le
    have hn : -θ.im≤s := by linarith [hh.1]
    simpa [Complex.mul_re] using hn
  · rw [polarMinus, Complex.norm_exp]
    apply Real.exp_le_exp_of_le
    simpa [Complex.mul_re] using hh.2

def polarCartesian (ρ : ℝ) (θ y : ℂ) : ℂ × ℂ :=
  cartesianOfPair ((ρ : ℂ)*y*polarPlus θ) ((ρ : ℂ)*y*polarMinus θ)

theorem polarCartesian_norm {ρ s M : ℝ} {θ y : ℂ}
    (hρ : 0≤ρ) (hθ : |θ.im|≤s) (hy : ‖y‖≤M) :
    ‖polarCartesian ρ θ y‖≤ρ*M*Real.exp s := by
  have hf := polar_factors_norm hθ
  have hb {u : ℂ} (hu : ‖u‖≤Real.exp s) : ‖(ρ : ℂ)*y*u‖≤ρ*M*Real.exp s := by
    rw [norm_mul, norm_mul, Complex.norm_of_nonneg hρ]
    exact mul_le_mul (mul_le_mul_of_nonneg_left hy hρ) hu (norm_nonneg _)
      (mul_nonneg hρ ((norm_nonneg y).trans hy))
  exact cartesianOfPair_norm (hb hf.1) (hb hf.2)

theorem polarCartesian_coordinates (ρ : ℝ) (θ y : ℂ) :
    (polarCartesian ρ θ y).1+Complex.I*(polarCartesian ρ θ y).2=(ρ : ℂ)*y*polarPlus θ ∧
      (polarCartesian ρ θ y).1-Complex.I*(polarCartesian ρ θ y).2=(ρ : ℂ)*y*polarMinus θ :=
  cartesianOfPair_coordinates _ _

end ABCFlow.Annular


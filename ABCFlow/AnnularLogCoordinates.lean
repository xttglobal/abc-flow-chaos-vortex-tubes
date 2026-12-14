/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnnularLogBounds
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic

/-! Exact logarithmic polar reconstruction and its real branch near one. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Annular

def radialLog (A B : ℂ) : ℂ := (Complex.log A+Complex.log B)/2
def angleIncrement (A B : ℂ) : ℂ := (Complex.log A-Complex.log B)/(2*Complex.I)

theorem logarithmic_reconstruction (A B : ℂ) :
    radialLog A B+angleIncrement A B*Complex.I=Complex.log A := by
  unfold radialLog angleIncrement
  field_simp
  <;> ring

theorem exponential_reconstruction {A : ℂ} (B : ℂ) (hA : A≠0) :
    Complex.exp (radialLog A B)*Complex.exp (angleIncrement A B*Complex.I)=A := by
  rw [← Complex.exp_add, logarithmic_reconstruction, Complex.exp_log hA]

theorem near_one_slit {A : ℂ} (hA : ‖A-1‖≤1/2) : A ∈ Complex.slitPlane :=
  Complex.mem_slitPlane_iff.mpr (Or.inl (near_one_re_pos hA))

theorem conjugate_log_coordinates {A : ℂ} (hA : ‖A-1‖≤1/2) :
    radialLog A (star A)=((Complex.log A).re : ℂ) ∧
      angleIncrement A (star A)=((Complex.log A).im : ℂ) := by
  have hc : Complex.log (star A)=star (Complex.log A) :=
    Complex.log_conj A (Complex.slitPlane_arg_ne_pi (near_one_slit hA))
  unfold radialLog angleIncrement
  rw [hc]
  constructor
  · apply Complex.ext <;> simp <;> ring
  · apply (div_eq_iff (mul_ne_zero (by norm_num) Complex.I_ne_zero)).mpr
    apply Complex.ext <;> simp <;> ring

theorem radialLog_analyticAt {A B : (ℂ × ℂ) → ℂ} {Z : ℂ × ℂ}
    (hA : AnalyticAt ℂ A Z) (hB : AnalyticAt ℂ B Z)
    (hAs : A Z ∈ Complex.slitPlane) (hBs : B Z ∈ Complex.slitPlane) :
    AnalyticAt ℂ (fun V => radialLog (A V) (B V)) Z := by
  exact ((hA.clog hAs).add (hB.clog hBs)).mul analyticAt_const

theorem angleIncrement_analyticAt {A B : (ℂ × ℂ) → ℂ} {Z : ℂ × ℂ}
    (hA : AnalyticAt ℂ A Z) (hB : AnalyticAt ℂ B Z)
    (hAs : A Z ∈ Complex.slitPlane) (hBs : B Z ∈ Complex.slitPlane) :
    AnalyticAt ℂ (fun V => angleIncrement (A V) (B V)) Z := by
  exact ((hA.clog hAs).sub (hB.clog hBs)).mul analyticAt_const

end ABCFlow.Annular


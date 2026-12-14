/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserLinearCorrection

/-! Quantitative bounds on the actual coupled corrections and their actual
angle derivatives, retaining two strip losses and the absolute twist factor. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Cohomological

def valueLoss (K C δ : ℝ) : ℝ := 64*K*C/δ^3
def derivativeLoss (K C δ : ℝ) : ℝ := 1024*K*C/δ^4

theorem correction_bounds {f g : ℂ → ℂ} {ω γ r s t Kf Kg C : ℝ}
    (hf : StripInput f r Kf) (hg : StripInput g r Kg) (hc : RotationEstimate ω C)
    (hs : 0<s) (hts : t<s) (hsr : s<r) (hw₁ : r-s≤1) (hw₂ : s-t≤1)
    {z : ℂ} (hz : |z.im|≤t) :
    ‖correctionU f g ω γ z‖≤valueLoss Kf C (r-s)+
      |γ| * valueLoss (valueLoss Kg C (r-s)) C (s-t) ∧
    ‖correctionV f g ω γ z‖≤Kf/|γ|+valueLoss Kg C (r-s) ∧
    ‖deriv (correctionU f g ω γ) z‖≤derivativeLoss Kf C (r-s)+
      |γ| * derivativeLoss (valueLoss Kg C (r-s)) C (s-t) ∧
    ‖deriv (correctionV f g ω γ) z‖≤derivativeLoss Kg C (r-s) := by
  have hr := hs.trans hsr
  have hF := hf.solve_spec hr hc
  have hG := hg.solve_spec hr hc
  have hGG := (hg.solve_input hr hc hsr hw₁).solve_spec hs hc
  have hzs : z∈strip s := hz.trans_lt hts
  have hzr : z∈strip r := lt_trans hzs hsr
  have bF := hF.2.2.2.1 s hsr hw₁ z hzs.le
  have bG := hG.2.2.2.1 s hsr hw₁ z hzs.le
  have bGG := hGG.2.2.2.1 t hts hw₂ z hz
  have hnorm : ‖(γ : ℂ)‖=|γ| := by simp
  have hdu : deriv (correctionU f g ω γ) z=
      deriv (solve f ω) z+(γ : ℂ)*deriv (solve (solve g ω) ω) z :=
    ((hF.1 z hzr).differentiableAt.hasDerivAt.add
      ((hGG.1 z hzs).differentiableAt.hasDerivAt.const_mul (γ : ℂ))).deriv
  have hdv : deriv (correctionV f g ω γ) z=deriv (solve g ω) z := by
    have hh : HasDerivAt (correctionV f g ω γ) (0+deriv (solve g ω) z) z :=
      (hasDerivAt_const z (-mean f/(γ : ℂ))).add (hG.1 z hzr).differentiableAt.hasDerivAt
    simpa only [zero_add] using hh.deriv
  refine ⟨?_,?_,?_,?_⟩
  · calc
      ‖correctionU f g ω γ z‖ ≤ ‖solve f ω z‖+‖(γ : ℂ)*solve (solve g ω) ω z‖ := norm_add_le _ _
      _ = ‖solve f ω z‖+|γ| * ‖solve (solve g ω) ω z‖ := by rw [norm_mul,hnorm]
      _ ≤ _ := add_le_add bF.1 (mul_le_mul_of_nonneg_left bGG.1 (abs_nonneg γ))
  · calc
      ‖correctionV f g ω γ z‖ ≤ ‖-mean f/(γ : ℂ)‖+‖solve g ω z‖ := norm_add_le _ _
      _ = ‖mean f‖/|γ|+‖solve g ω z‖ := by rw [norm_div,norm_neg,hnorm]
      _ ≤ _ := add_le_add (div_le_div_of_nonneg_right (hf.mean_bound hr) (abs_nonneg γ)) bG.1
  · rw [hdu]
    calc
      _ ≤ ‖deriv (solve f ω) z‖+‖(γ : ℂ)*deriv (solve (solve g ω) ω) z‖ := norm_add_le _ _
      _ = ‖deriv (solve f ω) z‖+|γ| * ‖deriv (solve (solve g ω) ω) z‖ := by rw [norm_mul,hnorm]
      _ ≤ _ := add_le_add bF.2 (mul_le_mul_of_nonneg_left bGG.2 (abs_nonneg γ))
  · rw [hdv]
    exact bG.2

end ABCFlow.Cohomological


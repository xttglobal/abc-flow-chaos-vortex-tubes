/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserShearResidual
import ABCFlow.MoserActualResidual

/-! Original analytic inputs discharge the refined pointwise residual bound.
Only actual conjugacy and the three evaluation-domain gates are supplied. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.Moser
open Cohomological

def sharpResidualBound (Kf Kg C γ r s t b η β : ℝ) (κ ℓ : ℝ≥0) : ℝ :=
  (max (uAngle Kf Kg C γ r s t) (vAngle Kg C r s)*|γ| * β+
    (κ : ℝ)*(Kg+(Kg/(b+η))*β)+
    (ℓ : ℝ)*max (uValue Kf Kg C γ r s t) (vValue Kf Kg C γ r s)+
    2*Kg*β^2/(b+η-β)^2)/(1-(κ : ℝ))

theorem actual_shear_point_bound {f g : (ℂ × ℂ) → ℂ} {N : (ℂ × ℂ) → ℂ × ℂ}
    {ω γ ν c r s t b α β Kf Kg C η δ : ℝ} {P : Set ℂ} {κ ℓ : ℝ≥0}
    (hf : StripFamily f r Kf P) (hg : StripFamily g r Kg P)
    (hP : IsOpen P) (hc : RotationEstimate ω C)
    (hs : 0<s) (hts : t<s) (hsr : s<r) (hw₁ : r-s≤1) (hw₂ : s-t≤1)
    (hη : 0<η) (hball : Metric.closedBall (c : ℂ) (b+η)⊆P)
    (hbound : correctionDerivativeBound Kf Kg C γ r s t η≤(κ : ℝ)) (hκ : κ<1)
    (hβ : 0≤β) (hβb : β≤b) (hγ : γ≠0) (hshear : α+|γ| * β≤t)
    (hω : ω=ν+γ*c) (hδ : 0<δ) (hwidth : t+δ≤r)
    (hinput : inputDerivativeBound Kf Kg δ η≤(ℓ : ℝ))
    {p : ℂ × ℂ} (hp : p∈polydomain α β (c : ℂ))
    (hUp : changeMap f g ω γ p∈polydomain t b (c : ℂ))
    (hNp : N p∈polydomain t b (c : ℂ))
    (hconj : changeMap f g ω γ (N p)=twistMap f g ν γ (changeMap f g ω γ p)) :
    ‖driftResidual N ν γ (radialMeanAffine g (c : ℂ)) p‖≤
      sharpResidualBound Kf Kg C γ r s t b η β κ ℓ := by
  have hαt : α≤t := (le_add_of_nonneg_right (mul_nonneg (abs_nonneg γ) hβ)).trans hshear
  have hpSource := polydomain_mono hαt hβb hp
  have hy : p.2∈P := moving_parameter_disk hball hpSource.2 (Metric.mem_closedBall_self hη.le)
  have hH := correction_lipschitz hf hg hP hc hs hts hsr hw₁ hw₂ hη hball hbound
  have hF := input_lipschitz hf hg hP hδ hwidth hη hball hinput
  have hA := shear_mem_polydomain (ν := ν) hp hshear hβb
  have hT := translate_mem_polydomain ω hpSource
  have hβR : β<b+η := by linarith
  have hm := radialMean_affine_bounds hg (hs.trans hsr) hP hβ hβR hball
    (Metric.ball_subset_closedBall hp.2)
  have hb : ‖p.2-(c : ℂ)‖≤β := by
    simpa only [Metric.mem_closedBall,dist_eq_norm] using Metric.ball_subset_closedBall hp.2
  have hB := correction_norm (γ := γ) hf hg hc hs hts hsr hw₁ hw₂ hpSource.1.le hy
  have hlin := correction_equations (hf.slice hy) (hg.slice hy) hc hs hsr hw₁ hγ p.1
    (lt_trans hpSource.1 hts)
  have hres := residual_eq_of_conjugacy hconj hlin.1 hlin.2
  exact preintersection_shear_bound hκ hH hF hA hNp hpSource hUp hB hm.1 hm.2
    (correction_shear_bound hf hg hc hs hts hsr hw₁ hw₂ hω hy hT.1 hA.1 hb) hres.1 hres.2

end ABCFlow.Moser


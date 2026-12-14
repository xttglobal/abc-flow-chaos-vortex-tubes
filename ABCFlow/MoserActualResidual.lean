/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserActualConjugate
import ABCFlow.MoserMeanAffine
import ABCFlow.MoserResidualEstimate
import ABCFlow.MoserInputLipschitz

/-! One actual nonlinear conjugation with an explicit pre-intersection bound.
The actual affine radial drift is subtracted, not set to zero. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.Moser
open Cohomological

theorem actual_residual_bound {f g : (ℂ × ℂ) → ℂ}
    {ω γ ν y₀ r s t b a d α β Kf Kg C η ρ δ : ℝ} {P : Set ℂ} {κ ℓ : ℝ≥0}
    (hf : StripFamily f r Kf P) (hg : StripFamily g r Kg P)
    (hP : IsOpen P) (hc : RotationEstimate ω C)
    (hs : 0<s) (hts : t<s) (hsr : s<r) (hw₁ : r-s≤1) (hw₂ : s-t≤1)
    (hη : 0<η) (hball : Metric.closedBall (y₀ : ℂ) (b+η)⊆P)
    (hbound : correctionDerivativeBound Kf Kg C γ r s t η≤(κ : ℝ)) (hκ : κ<1)
    (ha : 0<a) (hd : 0<d) (hρ : 0≤ρ) (hρa : ρ≤t-a) (hρb : ρ≤b-d)
    (hdisp : max (uValue Kf Kg C γ r s t) (vValue Kf Kg C γ r s)≤(1-(κ : ℝ))*ρ)
    (hα : 0<α) (hβ : 0<β) (hγ : γ≠0)
    (hangle : (α+uValue Kf Kg C γ r s t)+|γ| * (β+vValue Kf Kg C γ r s)+Kf≤a)
    (hradial : (β+vValue Kf Kg C γ r s)+Kg≤d)
    (hαa : α≤a) (hβd : β≤d) (hω : ω=ν+γ*y₀)
    (hδ : 0<δ) (hwidth : t+δ≤r) (hinput : inputDerivativeBound Kf Kg δ η≤(ℓ : ℝ)) :
    ∃ e : OpenPartialHomeomorph (ℂ × ℂ) (ℂ × ℂ),
      (e : (ℂ × ℂ) → ℂ × ℂ)=changeMap f g ω γ ∧
      e.source=polydomain t b (y₀ : ℂ) ∧
      Set.MapsTo (conjugate e f g ν γ) (polydomain α β (y₀ : ℂ)) e.source ∧
      ContDiffOn ℂ 1 (conjugate e f g ν γ) (polydomain α β (y₀ : ℂ)) ∧
      (∀ p∈polydomain α β (y₀ : ℂ),
        changeMap f g ω γ (conjugate e f g ν γ p)=twistMap f g ν γ (changeMap f g ω γ p) ∧
        ‖driftResidual (conjugate e f g ν γ) ν γ (radialMeanAffine g (y₀ : ℂ)) p‖≤
          ((κ : ℝ)*(|γ| * β+(Kg+(Kg/(b+η))*β))+
            (ℓ : ℝ)*max (uValue Kf Kg C γ r s t) (vValue Kf Kg C γ r s)+
            2*Kg*β^2/(b+η-β)^2)/(1-(κ : ℝ))) := by
  obtain ⟨e,he,hsource,_,_,_,_,_,_,_,hNmap,hNreg,hres⟩ :=
    actual_conjugate hf hg hP hc hs hts hsr hw₁ hw₂ hη hball hbound hκ
      ha hd hρ hρa hρb hdisp hα hβ hγ hangle hradial
  have hat : a≤t := by linarith
  have hdb : d≤b := by linarith
  have hinner : polydomain α β (y₀ : ℂ)⊆polydomain t b (y₀ : ℂ) :=
    polydomain_mono (hαa.trans hat) (hβd.trans hdb)
  have hH := correction_lipschitz hf hg hP hc hs hts hsr hw₁ hw₂ hη hball hbound
  have hF := input_lipschitz hf hg hP hδ hwidth hη hball hinput
  have hβR : β<b+η := by linarith
  have hBrho : max (uValue Kf Kg C γ r s t) (vValue Kf Kg C γ r s)≤ρ := by
    apply hdisp.trans
    have hh := mul_le_mul_of_nonneg_right (sub_le_self 1 κ.coe_nonneg) hρ
    simpa only [one_mul] using hh
  refine ⟨e,he,hsource,hNmap,hNreg,?_⟩
  intro p hp
  have hpSource := hinner hp
  have hy : p.2∈P := moving_parameter_disk hball hpSource.2 (Metric.mem_closedBall_self hη.le)
  have hB := correction_norm (γ := γ) hf hg hc hs hts hsr hw₁ hw₂ hpSource.1.le hy
  have hUp : changeMap f g ω γ p∈polydomain t b (y₀ : ℂ) := by
    apply closedBall_subset_polydomain ((polydomain_mono hαa hβd) hp) hρa hρb
    rw [Metric.mem_closedBall,dist_eq_norm]
    have hchange : changeMap f g ω γ p-p=correction f g ω γ p := by unfold changeMap; abel
    rw [hchange]
    exact hB.trans hBrho
  have hNp : conjugate e f g ν γ p∈polydomain t b (y₀ : ℂ) := by
    rw [← hsource]
    exact hNmap hp
  have hmean := radialMean_affine_bounds hg (hs.trans hsr) hP hβ.le hβR hball
    (Metric.ball_subset_closedBall hp.2)
  have hb : ‖p.2-(y₀ : ℂ)‖≤β := by
    simpa only [Metric.mem_closedBall,dist_eq_norm] using (Metric.ball_subset_closedBall hp.2)
  exact ⟨(hres p hp).1,preintersection_bound hω hκ hH hF
    (translate_mem_polydomain ω hpSource) hNp hpSource hUp hb hB hmean.1 hmean.2
    (hres p hp).2.1 (hres p hp).2.2⟩

end ABCFlow.Moser


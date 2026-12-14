/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserActualResidual
import ABCFlow.MoserRealMaps
import ABCFlow.MoserMapDeck

/-! The same actual residual-bounded conjugate preserves real points and
commutes with a full turn. All source, original-input and target gates proved. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.Moser
open Cohomological RealPair

theorem actual_symmetric_residual {f g : (ℂ × ℂ) → ℂ}
    {ω γ ν y₀ r s t b a d α β Kf Kg C η ρ δ : ℝ} {P : Set ℂ} {κ ℓ : ℝ≥0}
    (hf : StripFamily f r Kf P) (hg : StripFamily g r Kg P)
    (hfr : RealOn f (strip r×ˢP)) (hgr : RealOn g (strip r×ˢP))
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
            2*Kg*β^2/(b+η-β)^2)/(1-(κ : ℝ)) ∧
        (imagPart p=0 → imagPart (conjugate e f g ν γ p)=0) ∧
        conjugate e f g ν γ (translate (2*Real.pi) p)=translate (2*Real.pi) (conjugate e f g ν γ p)) := by
  obtain ⟨e,he,hsource,hNmap,hNreg,hres⟩ :=
    actual_residual_bound hf hg hP hc hs hts hsr hw₁ hw₂ hη hball hbound hκ
      ha hd hρ hρa hρb hdisp hα hβ hγ hangle hradial hαa hβd hω hδ hwidth hinput
  have hat : a≤t := by linarith
  have hdb : d≤b := by linarith
  have hinner : polydomain α β (y₀ : ℂ)⊆polydomain t b (y₀ : ℂ) :=
    polydomain_mono (hαa.trans hat) (hβd.trans hdb)
  have hparam (p : ℂ × ℂ) (hp : p∈polydomain t b (y₀ : ℂ)) : p.2∈P :=
    moving_parameter_disk hball hp.2 (Metric.mem_closedBall_self hη.le)
  have hBrho : max (uValue Kf Kg C γ r s t) (vValue Kf Kg C γ r s)≤ρ := by
    apply hdisp.trans
    have hh := mul_le_mul_of_nonneg_right (sub_le_self 1 κ.coe_nonneg) hρ
    simpa only [one_mul] using hh
  refine ⟨e,he,hsource,hNmap,hNreg,?_⟩
  intro p hp
  have hpSource := hinner hp
  have hpE : p∈e.source := by rwa [hsource]
  have hB := correction_norm (γ := γ) hf hg hc hs hts hsr hw₁ hw₂ hpSource.1.le (hparam p hpSource)
  have hUp : changeMap f g ω γ p∈polydomain t b (y₀ : ℂ) := by
    apply closedBall_subset_polydomain ((polydomain_mono hαa hβd) hp) hρa hρb
    rw [Metric.mem_closedBall,dist_eq_norm]
    have hchange : changeMap f g ω γ p-p=correction f g ω γ p := by unfold changeMap; abel
    rw [hchange]
    exact hB.trans hBrho
  have hEp : e p∈strip r×ˢP := by
    rw [congrFun he p]
    exact ⟨lt_trans hUp.1 (hts.trans hsr),hparam _ hUp⟩
  have hconj : e (conjugate e f g ν γ p)=twistMap f g ν γ (e p) := by
    rw [congrFun he _,congrFun he p]
    exact (hres p hp).1
  have hTarget : twistMap f g ν γ (e p)∈e.target := by
    rw [← hconj]
    exact e.map_source (hNmap hp)
  refine ⟨(hres p hp).1,(hres p hp).2,?_,conjugate_deck e he hsource hf hg hEp hTarget⟩
  intro hpr
  exact conjugate_real hf hg hfr hgr hP hc hs hts hsr hw₁ hw₂ hη hball hbound hκ
    e he hsource hpE hpr hEp hTarget

end ABCFlow.Moser


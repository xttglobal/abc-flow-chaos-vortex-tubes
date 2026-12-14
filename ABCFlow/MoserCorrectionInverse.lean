/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserCorrectionLipschitz
import ABCFlow.NearIdentityC1

/-! One actual joint-C1 inverse for the constructed Moser correction, with
explicit nested-domain containment and full-image metric estimates. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.Moser
open Cohomological

theorem correction_inverse {f g : (ℂ × ℂ) → ℂ}
    {ω γ r s t b a d Kf Kg C η ρ : ℝ} {c : ℂ} {P : Set ℂ} {κ : ℝ≥0}
    (hf : StripFamily f r Kf P) (hg : StripFamily g r Kg P)
    (hP : IsOpen P) (hc : RotationEstimate ω C)
    (hs : 0<s) (hts : t<s) (hsr : s<r) (hw₁ : r-s≤1) (hw₂ : s-t≤1)
    (hη : 0<η) (hball : Metric.closedBall c (b+η)⊆P)
    (hbound : correctionDerivativeBound Kf Kg C γ r s t η≤(κ : ℝ)) (hκ : κ<1)
    (ha : 0<a) (hd : 0<d) (hρ : 0≤ρ) (hρa : ρ≤t-a) (hρb : ρ≤b-d)
    (hdisp : max (uValue Kf Kg C γ r s t) (vValue Kf Kg C γ r s)≤(1-(κ : ℝ))*ρ) :
    ∃ e : OpenPartialHomeomorph (ℂ × ℂ) (ℂ × ℂ),
      (e : (ℂ × ℂ) → ℂ × ℂ)=(fun p => p+correction f g ω γ p) ∧
      e.source=polydomain t b c ∧
      e.target=(fun p => p+correction f g ω γ p) '' polydomain t b c ∧
      polydomain a d c⊆e.target ∧ (0,c)∈e.target ∧
      ContDiffOn ℂ 1 e e.source ∧ ContDiffOn ℂ 1 e.symm e.target ∧
      LipschitzOnWith ((1-κ)⁻¹) e.symm e.target ∧
      (∀ y∈e.target, ‖e.symm y-y‖≤max (uValue Kf Kg C γ r s t) (vValue Kf Kg C γ r s)) := by
  have hlip := correction_lipschitz hf hg hP hc hs hts hsr hw₁ hw₂ hη hball hbound
  have happ := NearIdentity.approximates_of_lipschitz hlip
  let e := NearIdentity.equiv (polydomain_open t b c) hκ happ
  have hdisc (p : ℂ × ℂ) (hp : p∈polydomain t b c) : Metric.closedBall p.2 η⊆P :=
    moving_parameter_disk hball hp.2
  have hparam (p : ℂ × ℂ) (hp : p∈polydomain t b c) : p.2∈P :=
    hdisc p hp (Metric.mem_closedBall_self hη.le)
  have hval (p : ℂ × ℂ) (hp : p∈polydomain t b c) :
      ‖correction f g ω γ p‖≤max (uValue Kf Kg C γ r s t) (vValue Kf Kg C γ r s) :=
    correction_norm hf hg hc hs hts hsr hw₁ hw₂ hp.1.le (hparam p hp)
  have hcover : polydomain a d c⊆e.target := by
    intro p hp
    have hb := closedBall_subset_polydomain hp hρa hρb
    have hpS := hb (Metric.mem_closedBall_self hρ)
    exact NearIdentity.mem_target_of_displacement (polydomain_open t b c) hκ happ
      hρ hb ((hval p hpS).trans hdisp)
  have hreg : ContDiffOn ℂ 1 (correction f g ω γ) (polydomain t b c) :=
    (correction_contDiffOn hf hg hP hc hs hsr hw₁).mono
      (fun p hp => ⟨lt_trans hp.1 hts,hparam p hp⟩)
  have hder : ∀ p∈polydomain t b c, ‖fderiv ℂ (correction f g ω γ) p‖<1 := by
    intro p hp
    exact ((correction_fderiv_norm hf hg hP hc hs hts hsr hw₁ hw₂ hp.1.le hη
      (hdisc p hp)).trans hbound).trans_lt (show (κ : ℝ)<1 from hκ)
  refine ⟨e,rfl,rfl,rfl,hcover,?_,contDiffOn_id.add hreg,?_,?_,?_⟩
  · exact hcover ⟨by simpa [strip] using ha,Metric.mem_ball_self hd⟩
  · exact NearIdentity.inverse_contDiffOn (polydomain_open t b c) hκ happ hreg hder
  · exact NearIdentity.inverse_lipschitz (polydomain_open t b c) hκ happ
  · intro y hy
    exact NearIdentity.inverse_displacement (polydomain_open t b c) hκ happ hval hy

end ABCFlow.Moser


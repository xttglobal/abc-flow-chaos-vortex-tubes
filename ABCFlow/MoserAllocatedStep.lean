/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserCoefficientBudget
import ABCFlow.MoserDerivativeBudget
import ABCFlow.MoserLocalAllocation
import ABCFlow.MoserActualSymmetries
import ABCFlow.MoserSharpMajorant

/-! Construct the same actual inverse and conjugate from original inputs and
one scalar allocation. No intersection or current radial zero is assumed;
the finite accumulated geometry can be applied after this construction. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.Moser
open Cohomological RealPair

theorem allocated_symmetric_step {f g : (ℂ × ℂ) → ℂ}
    {ω γ ν c r q R β Kf Kg C d : ℝ}
    (hf : StripFamily f r Kf (Metric.ball (c : ℂ) R))
    (hg : StripFamily g r Kg (Metric.ball (c : ℂ) R))
    (hfr : RealOn f (polydomain r R (c : ℂ))) (hgr : RealOn g (polydomain r R (c : ℂ)))
    (hc : RotationEstimate ω C) (hq : 0<q) (hq1 : q≤1) (hr : 0<r-8*q)
    (hR : 0<R) (hR1 : R≤1) (hβ : 0<β) (hβR : β≤R/8)
    (hfd : Kf≤d) (hgd : Kg≤d) (hγ : γ≠0) (hω : ω=ν+γ*c)
    (hwidth : (1+|γ|)*R≤8*q) (hsmall : coefficientBudget C γ q*d≤R/16) :
    ∃ (κ ℓ : ℝ≥0) (e : OpenPartialHomeomorph (ℂ × ℂ) (ℂ × ℂ)),
      (κ : ℝ)=5*coefficientBudget C γ q*d/R ∧ (ℓ : ℝ)=8*d/R ∧ κ<1 ∧
      (e : (ℂ × ℂ) → ℂ × ℂ)=changeMap f g ω γ ∧
      e.source=polydomain (r-2*q) (R/2) (c : ℂ) ∧
      Set.MapsTo (changeMap f g ω γ) e.source (polydomain r R (c : ℂ)) ∧
      Set.MapsTo (conjugate e f g ν γ) (polydomain (r-8*q) β (c : ℂ)) e.source ∧
      ContDiffOn ℂ 1 (conjugate e f g ν γ) (polydomain (r-8*q) β (c : ℂ)) ∧
      4*sharpResidualBound Kf Kg C γ r (r-q) (r-2*q) (R/2) (R/4) β κ ℓ≤
        ((192+8*|γ|)*coefficientBudget C γ q)*(d*β+d^2/R+d*(β/R)^2) ∧
      (∀ p∈polydomain (r-8*q) β (c : ℂ),
        changeMap f g ω γ (conjugate e f g ν γ p)=twistMap f g ν γ (changeMap f g ω γ p) ∧
        ‖driftResidual (conjugate e f g ν γ) ν γ (radialMeanAffine g (c : ℂ)) p‖≤
          sharpResidualBound Kf Kg C γ r (r-q) (r-2*q) (R/2) (R/4) β κ ℓ ∧
        (imagPart p=0 → imagPart (conjugate e f g ν γ p)=0) ∧
        conjugate e f g ν γ (translate (2*Real.pi) p)=translate (2*Real.pi) (conjugate e f g ν γ p)) := by
  have hr0 : 0<r := by linarith
  have hcP : (c : ℂ)∈Metric.ball (c : ℂ) R := Metric.mem_ball_self hR
  have hKf : 0≤Kf := (hf.slice hcP).nonneg hr0
  have hKg : 0≤Kg := (hg.slice hcP).nonneg hr0
  have hd : 0≤d := hKf.trans hfd
  have hrs : r-(r-q)=q := by ring
  have hst : (r-q)-(r-2*q)=q := by ring
  have hJ := coefficient_budget_one (γ := γ) hc.nonneg hq hq1
  have hJ0 : 0≤coefficientBudget C γ q := le_trans (by norm_num) hJ
  have hb := correction_coefficient_bounds (γ := γ) hKf hfd hgd hc.nonneg hq hq1 hrs hst
  have hdsmall : d≤R/16 := by nlinarith only [hJ,hd,hsmall]
  have hG : 0≤|γ| * R := mul_nonneg (abs_nonneg γ) hR.le
  have hreserve : R/4≤2*q := by nlinarith only [hwidth,hG]
  obtain ⟨κ,ℓ,hκeq,hℓeq,hder,hinput⟩ := derivative_budget_witnesses
    hJ0 hd hR hR1 hb.2 hb.1 hfd hgd hreserve
  have hκup : (κ : ℝ)≤5*coefficientBudget C γ q*d/R := hκeq.le
  have hℓup : (ℓ : ℝ)≤8*d/R := hℓeq.le
  have hκhalf := (derivative_small_of_value_small hR hsmall hκup).2
  have hκ : κ<1 := show (κ : ℝ)<1 by linarith
  have hu := ((le_max_left _ _).trans hb.1).trans hsmall
  have hv := ((le_max_right _ _).trans hb.1).trans hsmall
  have hm := local_margins hq hr hR hwidth hβR hu hv (hfd.trans hdsmall) (hgd.trans hdsmall) hκhalf.le
  have hη : 0<R/4 := by positivity
  have hball := centered_parameter_disk (c := (c : ℂ)) hR
  have hw₁ : r-(r-q)≤1 := hrs.le.trans hq1
  have hw₂ : (r-q)-(r-2*q)≤1 := hst.le.trans hq1
  have hδ : 0<2*q := by positivity
  have hwidth' : r-2*q+2*q≤r := by linarith
  obtain ⟨e,he,hsource,hNmap,hNreg,hdata⟩ := actual_symmetric_residual
    hf hg hfr hgr Metric.isOpen_ball hc hm.solve_pos hm.solve_order hm.solve_input hw₁ hw₂
    hη hball hder hκ hm.target_pos hη hη.le hm.inverse_angle hm.inverse_radial
    hm.displacement hr hβ hγ hm.forward_angle hm.forward_radial hm.inner_angle hm.inner_radial
    hω hδ hwidth' hinput
  have hparam (p : ℂ × ℂ) (hp : p∈polydomain (r-2*q) (R/2) (c : ℂ)) :
      p.2∈Metric.ball (c : ℂ) R :=
    moving_parameter_disk hball hp.2 (Metric.mem_closedBall_self hη.le)
  have hnorm (p : ℂ × ℂ) (hp : p∈polydomain (r-2*q) (R/2) (c : ℂ)) :
      ‖correction f g ω γ p‖≤max (uValue Kf Kg C γ r (r-q) (r-2*q)) (vValue Kf Kg C γ r (r-q)) :=
    correction_norm (γ := γ) hf hg hc hm.solve_pos hm.solve_order hm.solve_input hw₁ hw₂ hp.1.le (hparam p hp)
  have hUmap : Set.MapsTo (changeMap f g ω γ) e.source (polydomain r R (c : ℂ)) := by
    rw [hsource]
    exact whole_control_mapsTo
      (fun p hp => (norm_fst_le _).trans (hnorm p hp))
      (fun p hp => (norm_snd_le _).trans (hnorm p hp))
      (by have hh := hb.1.trans hsmall; linarith [hm.control_angle])
      (by have hh := hb.1.trans hsmall; linarith)
  have hmajor := sharp_residual_majorant hKg hgd hJ hR hβ.le hβR hb.2 hb.1 hκup hκhalf.le hℓup
  refine ⟨κ,ℓ,e,hκeq,hℓeq,hκ,he,hsource,hUmap,hNmap,hNreg,hmajor,?_⟩
  intro p hp
  have hpS : p∈polydomain (r-2*q) (R/2) (c : ℂ) :=
    polydomain_mono (by linarith) (by linarith) hp
  have hUp : changeMap f g ω γ p∈polydomain (r-2*q) (R/2) (c : ℂ) := by
    apply closedBall_subset_polydomain ((polydomain_mono hm.inner_angle hm.inner_radial) hp)
      hm.inverse_angle hm.inverse_radial
    rw [Metric.mem_closedBall,dist_eq_norm]
    have hh : changeMap f g ω γ p-p=correction f g ω γ p := by unfold changeMap; abel
    rw [hh]
    exact (hnorm p hpS).trans ((hb.1.trans hsmall).trans (by linarith))
  have hNp : conjugate e f g ν γ p∈polydomain (r-2*q) (R/2) (c : ℂ) := by
    rw [← hsource]; exact hNmap hp
  have hs := actual_shear_point_bound hf hg Metric.isOpen_ball hc hm.solve_pos hm.solve_order hm.solve_input
    hw₁ hw₂ hη hball hder hκ hβ.le (by linarith) hγ hm.shear_angle hω hδ hwidth' hinput
    hp hUp hNp (hdata p hp).1
  exact ⟨(hdata p hp).1,hs,(hdata p hp).2.2⟩

end ABCFlow.Moser


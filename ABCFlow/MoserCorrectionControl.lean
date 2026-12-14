/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserCoefficientBudget
import ABCFlow.MoserDerivativeBudget
import ABCFlow.MoserLocalAllocation
import ABCFlow.MoserPolarSeparation

/-! Export the actual correction controls needed by the finite accumulated
chart. Inverse or intersection arguments are not repeated here. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.Moser
open Cohomological RealPair

theorem allocated_correction_control {f g : (ℂ × ℂ) → ℂ}
    {ω γ c r q R Kf Kg C d : ℝ} {κ : ℝ≥0}
    (hf : StripFamily f r Kf (Metric.ball (c : ℂ) R))
    (hg : StripFamily g r Kg (Metric.ball (c : ℂ) R))
    (hfr : RealOn f (polydomain r R (c : ℂ))) (hgr : RealOn g (polydomain r R (c : ℂ)))
    (hc : RotationEstimate ω C) (hq : 0<q) (hq1 : q≤1) (hr : 0<r-8*q)
    (hR : 0<R) (hR1 : R≤1) (hfd : Kf≤d) (hgd : Kg≤d)
    (hκ : (κ : ℝ)=5*coefficientBudget C γ q*d/R) :
    LipschitzOnWith κ (correction f g ω γ) (polydomain (r-2*q) (R/2) (c : ℂ)) ∧
    (∀ p∈polydomain (r-2*q) (R/2) (c : ℂ),
      ‖(correction f g ω γ p).1‖≤coefficientBudget C γ q*d ∧
      ‖(correction f g ω γ p).2‖≤coefficientBudget C γ q*d) ∧
    (∀ p∈polydomain (r-2*q) (R/2) (c : ℂ),
      imagPart p=0 → imagPart (correction f g ω γ p)=0) ∧
    (∀ k : ℤ, ∀ p : ℂ × ℂ,
      correction f g ω γ (translate ((k : ℝ)*(2*Real.pi)) p)=correction f g ω γ p) ∧
    ContDiffOn ℂ 1 (correction f g ω γ) (polydomain (r-2*q) (R/2) (c : ℂ)) := by
  have hr0 : 0<r := by linarith
  have hs : 0<r-q := by linarith
  have hts : r-2*q<r-q := by linarith
  have hsr : r-q<r := by linarith
  have hrs : r-(r-q)=q := by ring
  have hst : (r-q)-(r-2*q)=q := by ring
  have hw₁ : r-(r-q)≤1 := hrs.le.trans hq1
  have hw₂ : (r-q)-(r-2*q)≤1 := hst.le.trans hq1
  have hη : 0<R/4 := by positivity
  have hball := centered_parameter_disk (c := (c : ℂ)) hR
  have hKf : 0≤Kf := (hf.slice (Metric.mem_ball_self hR)).nonneg hr0
  have hd : 0≤d := hKf.trans hfd
  have hb := correction_coefficient_bounds (γ := γ) hKf hfd hgd hc.nonneg hq hq1 hrs hst
  have hJ : 0≤coefficientBudget C γ q := le_trans (by norm_num)
    (coefficient_budget_one (γ := γ) hc.nonneg hq hq1)
  have hder : correctionDerivativeBound Kf Kg C γ r (r-q) (r-2*q) (R/4)≤(κ : ℝ) := by
    rw [hκ]
    exact correction_derivative_budget hJ hd hR hR1 hb.2 hb.1
  have hparam (p : ℂ × ℂ) (hp : p∈polydomain (r-2*q) (R/2) (c : ℂ)) :
      p.2∈Metric.ball (c : ℂ) R :=
    moving_parameter_disk hball hp.2 (Metric.mem_closedBall_self hη.le)
  refine ⟨correction_lipschitz hf hg Metric.isOpen_ball hc hs hts hsr hw₁ hw₂ hη hball hder,
    ?_,?_,correction_int_deck f g ω γ,?_⟩
  · intro p hp
    have hn := (correction_norm (γ := γ) hf hg hc hs hts hsr hw₁ hw₂ hp.1.le (hparam p hp)).trans hb.1
    exact ⟨(norm_fst_le _).trans hn,(norm_snd_le _).trans hn⟩
  · intro p hp hpr
    exact correction_real hfr hgr hr0 (hparam p hp) hpr
  · exact (correction_contDiffOn (γ := γ) hf hg Metric.isOpen_ball hc hs hsr hw₁).mono
      (fun p hp => ⟨lt_trans hp.1 hts,hparam p hp⟩)

end ABCFlow.Moser


/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserAllocatedStep

/-! Retain the sharp three-term bound for the same allocated
inverse, derivative witnesses, conjugate and domain data. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.Moser
open Cohomological RealPair

theorem allocated_symmetric_step_sharp {f g : (ℂ × ℂ) → ℂ}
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
        8*|γ| *coefficientBudget C γ q*d*β+
          144*coefficientBudget C γ q*d^2/R+48*d*(β/R)^2 ∧
      (∀ p∈polydomain (r-8*q) β (c : ℂ),
        changeMap f g ω γ (conjugate e f g ν γ p)=twistMap f g ν γ (changeMap f g ω γ p) ∧
        ‖driftResidual (conjugate e f g ν γ) ν γ (radialMeanAffine g (c : ℂ)) p‖≤
          sharpResidualBound Kf Kg C γ r (r-q) (r-2*q) (R/2) (R/4) β κ ℓ ∧
        (imagPart p=0 → imagPart (conjugate e f g ν γ p)=0) ∧
        conjugate e f g ν γ (translate (2*Real.pi) p)=translate (2*Real.pi) (conjugate e f g ν γ p)) := by
  obtain ⟨κ,ℓ,e,hκeq,hℓeq,hκlt,he,hsource,hUmap,hNmap,hNreg,hcoarse,hdata⟩ :=
    allocated_symmetric_step hf hg hfr hgr hc hq hq1 hr hR hR1 hβ hβR
      hfd hgd hγ hω hwidth hsmall
  have hr0 : 0<r := by linarith
  have hcP : (c : ℂ)∈Metric.ball (c : ℂ) R := Metric.mem_ball_self hR
  have hKf : 0≤Kf := (hf.slice hcP).nonneg hr0
  have hKg : 0≤Kg := (hg.slice hcP).nonneg hr0
  have hrs : r-(r-q)=q := by ring
  have hst : (r-q)-(r-2*q)=q := by ring
  have hJ : 0≤coefficientBudget C γ q :=
    le_trans (by norm_num) (coefficient_budget_one (γ := γ) hc.nonneg hq hq1)
  have hb := correction_coefficient_bounds (γ := γ) hKf hfd hgd hc.nonneg hq hq1 hrs hst
  have hκhalf := (derivative_small_of_value_small hR hsmall hκeq.le).2
  have hsharp := sharp_residual_three_terms hKg hgd hJ hR hβ.le hβR
    hb.2 hb.1 hκeq.le hκhalf.le hℓeq.le
  exact ⟨κ,ℓ,e,hκeq,hℓeq,hκlt,he,hsource,hUmap,hNmap,hNreg,hsharp,hdata⟩

end ABCFlow.Moser


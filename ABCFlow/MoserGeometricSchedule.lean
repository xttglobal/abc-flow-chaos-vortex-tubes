/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserGeometricBudgets
import ABCFlow.MoserSharpStageExtension

/-! The geometric schedule supplies every scalar and cumulative gate of the
actual sharp finite extension. Analytic initial data remain explicit. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal BigOperators

namespace ABCFlow.Moser.Geometric
open Cohomological NearIdentity

abbrev ScheduledStage {C γ q R d : ℝ} (h : Seed C γ q R d)
    (a c ν : ℝ) (K : ℂ → ℂ) (n : ℕ) :=
  AnalyticStage (analyticWidth a q) (radiusSeq R) (controlWidth a q)
    (controlRadiusSeq R) (errorSeq d) c ν γ h.lipschitzSeq
    (componentSeq C γ q d) (componentSeq C γ q d) K n

variable {C γ q R d : ℝ} (h : Seed C γ q R d)
include h

theorem Seed.width_lower {a : ℝ} (n : ℕ) :
    a < analyticWidth a q n ∧ a < controlWidth a q n := by
  have hp := (loss_seq_bounds h.q_pos h.q_le_one n).1
  constructor
  · dsimp [analyticWidth]; linarith
  · cases n with
    | zero => dsimp [controlWidth, analyticWidth, lossSeq]; linarith [h.q_pos]
    | succ n =>
      dsimp [controlWidth, analyticWidth]
      have hh := (loss_seq_bounds h.q_pos h.q_le_one n).1
      linarith

theorem Seed.domain_inclusions {a : ℝ} (n : ℕ) :
    analyticWidth a q n ≤ controlWidth a q n ∧ radiusSeq R n ≤ controlRadiusSeq R n ∧
      controlWidth a q (n+1) ≤ controlWidth a q n ∧
      controlRadiusSeq R (n+1) ≤ controlRadiusSeq R n := by
  cases n with
  | zero =>
    refine ⟨le_rfl, ?_, ?_, ?_⟩
    · simp only [radiusSeq, pow_zero, mul_one, controlRadiusSeq]
      exact le_refl R
    · dsimp [controlWidth, analyticWidth, lossSeq]; linarith [h.q_pos]
    · simp only [controlRadiusSeq, radiusSeq, pow_zero, mul_one]
      linarith [h.radius_pos]
  | succ n =>
    have hq := (loss_seq_bounds h.q_pos h.q_le_one n).1
    have hr := (h.radius_bounds n).1
    have hs := (h.local_margins n).2.2
    refine ⟨?_, ?_, ?_, ?_⟩
    · rw [analytic_width_step, controlWidth]; linarith
    · change radiusSeq R (n+1) ≤ radiusSeq R n/2
      linarith
    · simp only [controlWidth, analyticWidth, lossSeq]
      linarith
    · change radiusSeq R (n+1)/2 ≤ radiusSeq R n/2
      linarith

theorem Seed.extend_stage {a c ν ω ε : ℝ} {K : ℂ → ℂ} {n : ℕ}
    (ha : 0 < a) (hwidth : (1+|γ|)*R ≤ 8*q)
    (hcpos : R+2*componentSeq C γ q d 0 ≤ c)
    (hε : c+R+2*componentSeq C γ q d 0 ≤ ε)
    (hc : RotationEstimate ω C) (hγ : γ ≠ 0) (hω : ω=ν+γ*c)
    (hinter : ∀ ρ : Circle → ℝ, Continuous ρ → (∀ w, 0 < ρ w) → (∀ w, ρ w < ε) →
      (RadialGeometry.graph ρ ∩ K '' RadialGeometry.graph ρ).Nonempty)
    (S : ScheduledStage h a c ν K n) :
    ∃ (S' : ScheduledStage h a c ν K (n+1))
      (e : OpenPartialHomeomorph (ℂ × ℂ) (ℂ × ℂ)),
      (∀ j < n, S'.H j=S.H j) ∧ (∀ j ≤ n, S'.M j=S.M j) ∧
      S'.H n=correction (angularResidual (S.M n) ν γ) (radialResidual (S.M n)) ω γ ∧
      S'.M (n+1)=conjugate e (angularResidual (S.M n) ν γ) (radialResidual (S.M n)) ν γ ∧
      e.source=domainSequence (controlWidth a q) (controlRadiusSeq R) c (n+1) ∧
      (e : (ℂ × ℂ) → ℂ × ℂ)=changeMap (angularResidual (S.M n) ν γ)
        (radialResidual (S.M n)) ω γ := by
  have hqn := loss_seq_bounds h.q_pos h.q_le_one n
  have hRn := h.radius_bounds n
  have hm := h.local_margins n
  have hgeom := h.geometric_budgets hcpos hε (n+1)
  exact S.extend_sharp hc hγ hω hqn.1 hqn.2
    (ha.trans (h.width_lower (n+1)).1) hRn.1 hRn.2.2 (h.radius_bounds (n+1)).1 hm.2.2
    (analytic_width_step a q n) rfl rfl (h.angular_reserve hwidth n) hm.1
    (h.lipschitz_formula n) le_rfl le_rfl (h.sharp_contraction n)
    (h.total_budgets (n+1)).2.2 hgeom.1 hgeom.2 hinter

end ABCFlow.Moser.Geometric


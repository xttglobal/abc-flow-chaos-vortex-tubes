/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserScheduleBounds
import ABCFlow.MoserStageExtension

/-! The integer-power schedule discharges every scalar gate of the actual
finite analytic extension, from initial reserves only. Initial analytic
families and the original planar intersection property remain inputs. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal BigOperators

namespace ABCFlow.Moser
open Cohomological NearIdentity

abbrev ScheduledStage {C γ q x z : ℝ} (h : ScaleSeed C γ q x z)
    (a c ν : ℝ) (K : ℂ → ℂ) (n : ℕ) :=
  AnalyticStage (analyticWidth a q) (analyticRadius x z) (controlWidth a q)
    (controlRadius x z) (errorSize x z) c ν γ h.lipschitzSeq
    (componentSeq C γ q x z) (componentSeq C γ q x z) K n

theorem ScaleSeed.geometric_budgets {C γ q x z c ε : ℝ}
    (h : ScaleSeed C γ q x z)
    (hc : analyticRadius x z 0+2*componentSeq C γ q x z 0≤c)
    (hε : c+analyticRadius x z 0+2*componentSeq C γ q x z 0≤ε) (n : ℕ) :
    (∑ i∈Finset.range n, componentSeq C γ q x z i)≤c-controlRadius x z n ∧
      c+analyticRadius x z n+(∑ i∈Finset.range n, componentSeq C γ q x z i)≤ε := by
  have hh := (h.total_budgets n).1
  constructor
  · linarith [h.control_radius_le_initial n]
  · linarith [h.radius_le_initial n]

theorem ScaleSeed.extend_stage {C γ q x z a c ν ω ε : ℝ} {K : ℂ → ℂ} {n : ℕ}
    (h : ScaleSeed C γ q x z) (ha : 0<a)
    (hwidth : (1+|γ|)*analyticRadius x z 0≤8*q)
    (hcpos : analyticRadius x z 0+2*componentSeq C γ q x z 0≤c)
    (hε : c+analyticRadius x z 0+2*componentSeq C γ q x z 0≤ε)
    (hc : RotationEstimate ω C) (hγ : γ≠0) (hω : ω=ν+γ*c)
    (hinter : ∀ ρ : Circle → ℝ, Continuous ρ → (∀ w, 0<ρ w) → (∀ w, ρ w<ε) →
      (RadialGeometry.graph ρ∩K '' RadialGeometry.graph ρ).Nonempty)
    (S : ScheduledStage h a c ν K n) :
    ∃ (S' : ScheduledStage h a c ν K (n+1))
      (e : OpenPartialHomeomorph (ℂ × ℂ) (ℂ × ℂ)),
      (∀ j<n, S'.H j=S.H j) ∧ (∀ j≤n, S'.M j=S.M j) ∧
      S'.H n=correction (angularResidual (S.M n) ν γ) (radialResidual (S.M n)) ω γ ∧
      S'.M (n+1)=conjugate e (angularResidual (S.M n) ν γ) (radialResidual (S.M n)) ν γ ∧
      e.source=domainSequence (controlWidth a q) (controlRadius x z) c (n+1) ∧
      (e : (ℂ × ℂ) → ℂ × ℂ)=changeMap (angularResidual (S.M n) ν γ) (radialResidual (S.M n)) ω γ := by
  have hqn := loss_seq_bounds h.q_pos h.q_le_one n
  have hRn := h.radius_bounds n
  have hRnext := h.radius_bounds (n+1)
  have hm := scalar_seq_local_margins h.C_nonneg h.q_pos h.q_le_one h.x_pos h.z_pos
    h.z_small h.x_le h.threshold n
  have hcon := scalar_seq_contraction h.C_nonneg h.q_pos h.q_le_one h.x_pos h.z_pos
    h.z_small h.x_le h.threshold n
  have hdn : 0≤errorSize x z (n+1) :=
    pow_nonneg (scalar_seq_invariants h.x_pos h.z_pos h.z_small h.x_le (n+1)).2.2.1.le 9
  have hgeom := h.geometric_budgets hcpos hε (n+1)
  apply S.extend hc hγ hω hqn.1 hqn.2
    (ha.trans (h.width_lower (n+1)).1) hRn.1 hRn.2.1 hRnext.1 hRn.2.2
    (analytic_width_step a q n) rfl rfl (h.angular_reserve hwidth n) hm.1
    (h.lipschitz_formula n) le_rfl le_rfl _ (h.total_budgets (n+1)).2.2
    hgeom.1 hgeom.2 hinter
  exact hcon.trans (by change errorSize x z (n+1)/2≤errorSize x z (n+1); linarith)

end ABCFlow.Moser


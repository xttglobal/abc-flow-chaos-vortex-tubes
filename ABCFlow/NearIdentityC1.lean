/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuantitativeNearIdentity
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.SpecificLimits.Normed

/-! C1 regularity of the same quantitative inverse, using the actual derivative
id+DH and its convergent geometric-series inverse. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.NearIdentity

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

theorem exists_equiv_id_add {D : E →L[ℂ] E} (hD : ‖D‖<1) :
    ∃ L : E ≃L[ℂ] E, (L : E →L[ℂ] E)=ContinuousLinearMap.id ℂ E+D := by
  have hu : IsUnit (1-(-D)) := isUnit_one_sub_of_norm_lt_one (by simpa only [norm_neg] using hD)
  obtain ⟨u,hu⟩ := hu
  refine ⟨ContinuousLinearEquiv.ofUnit u,?_⟩
  change (u : E →L[ℂ] E)=ContinuousLinearMap.id ℂ E+D
  simpa only [sub_neg_eq_add,ContinuousLinearMap.one_def] using hu

variable [NontrivialTopology E]

theorem inverse_contDiffOn {H : E → E} {S : Set E} {κ : ℝ≥0}
    (hS : IsOpen S) (hκ : κ<1)
    (ha : ApproximatesLinearOn (perturb H) (ContinuousLinearMap.id ℂ E) S κ)
    (hH : ContDiffOn ℂ 1 H S) (hD : ∀ x∈S, ‖fderiv ℂ H x‖<1) :
    ContDiffOn ℂ 1 (equiv hS hκ ha).symm (equiv hS hκ ha).target := by
  intro y hy
  let e := equiv hS hκ ha
  have hx : e.symm y∈S := e.map_target hy
  have hn := hS.mem_nhds hx
  have hHC := hH.contDiffAt hn
  have hHD := hH.differentiableOn_one.differentiableAt hn
  obtain ⟨L,hL⟩ := exists_equiv_id_add (hD (e.symm y) hx)
  have hpert : HasFDerivAt (perturb H) (L : E →L[ℂ] E) (e.symm y) := by
    rw [hL]
    exact (hasFDerivAt_id (e.symm y)).add hHD.hasFDerivAt
  have hpertC : ContDiffAt ℂ 1 (perturb H) (e.symm y) := contDiffAt_id.add hHC
  exact (e.contDiffAt_symm hy hpert hpertC).contDiffWithinAt

end ABCFlow.NearIdentity


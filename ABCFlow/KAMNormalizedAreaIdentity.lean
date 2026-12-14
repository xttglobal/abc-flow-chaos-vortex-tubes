/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMNormalizedAreaReturn

/-! Transport the actual neighborhood area identity through centering and
the real-linear normalized coordinates. A fixed-point determinant alone is
not used to infer a neighborhood identity. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM.AnalyticAreaReturnNeighborhood
open OrientedEllipticBasis Filter
open scoped Topology
variable {c : Core} {m : Plane} {T : ℝ}

theorem centeredAreaReturn_fderiv_at (N : AnalyticAreaReturnNeighborhood c m T) (v : Plane) :
    fderiv ℝ N.centeredAreaReturn v =
      fderiv ℝ N.areaReturn (straighten c (m 0) m+v) := by
  unfold centeredAreaReturn
  rw [fderiv_sub_const,fderiv_comp_add_left]

theorem normalizedAreaReturn_det_at (N : AnalyticAreaReturnNeighborhood c m T)
    (z : ℂ) (hσ : 0<sigma N.areaDerivativeMatrix z) (w : ℂ) :
    (fderiv ℝ (N.normalizedAreaReturn z) w).toLinearMap.det =
      (fderiv ℝ N.areaReturn
        (straighten c (m 0) m+inverseCoordinateCLM N.areaDerivativeMatrix z w)).toLinearMap.det := by
  let e := coordinateEquiv N.areaDerivativeMatrix z hσ
  have he : (fderiv ℝ (N.normalizedAreaReturn z) w).toLinearMap =
      (e.toLinearEquiv : Plane →ₗ[ℝ] ℂ) ∘ₗ
        (fderiv ℝ N.areaReturn
          (straighten c (m 0) m+inverseCoordinateCLM N.areaDerivativeMatrix z w)).toLinearMap ∘ₗ
        (e.toLinearEquiv.symm : ℂ →ₗ[ℝ] Plane) := by
    ext v
    have h := normalized_iterated N.areaDerivativeMatrix z hσ N.centeredAreaReturn 1 w ![v]
    simp only [iteratedFDeriv_one_apply] at h
    change fderiv ℝ (N.normalizedAreaReturn z) w v =
      coordinateCLM N.areaDerivativeMatrix z
        (fderiv ℝ N.centeredAreaReturn (inverseCoordinateCLM N.areaDerivativeMatrix z w)
          (inverseCoordinateCLM N.areaDerivativeMatrix z v)) at h
    rw [N.centeredAreaReturn_fderiv_at] at h
    exact h
  rw [he,LinearMap.det_conj]

theorem normalizedAreaReturn_eventually_det_one (N : AnalyticAreaReturnNeighborhood c m T)
    (z : ℂ) (hσ : 0<sigma N.areaDerivativeMatrix z) :
    ∀ᶠ w in 𝓝 (0 : ℂ), (fderiv ℝ (N.normalizedAreaReturn z) w).toLinearMap.det=1 := by
  have ht : Tendsto (fun w : ℂ => straighten c (m 0) m+
      inverseCoordinateCLM N.areaDerivativeMatrix z w) (𝓝 0) (𝓝 (straighten c (m 0) m)) := by
    have hc : ContinuousAt (fun w : ℂ => straighten c (m 0) m+
        inverseCoordinateCLM N.areaDerivativeMatrix z w) 0 :=
      continuousAt_const.add (inverseCoordinateCLM N.areaDerivativeMatrix z).continuous.continuousAt
    simpa only [ContinuousAt,map_zero,add_zero] using hc
  filter_upwards [ht.eventually (N.domain_open.mem_nhds N.core_in_domain)] with w hw
  rw [N.normalizedAreaReturn_det_at z hσ]
  exact (N.regular _ hw).2.2.2.2.2

end ABCFlow.KAM.AnalyticAreaReturnNeighborhood


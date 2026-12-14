/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMStraightening

/-! Flux preservation and area conjugation for actual scaled ABC return germs.
The event equation is an explicit hypothesis; no existence of a certified
core, no return jet and no KAM theorem is hidden in this interface.
-/

set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM

open Filter Set MeasureTheory
open scoped Topology

/-- Exact deck-translated return equation, in the recorded section chart. -/
def ReturnEquation (c : Core) (τ : Plane → ℝ) (P : Plane → Plane) (u : Plane) : Prop :=
  ∀ᶠ v in 𝓝 u, chart c (P v) + scaledDeck (winding c) = scaledFlow (τ v) (chart c v)

theorem return_flux (c : Core) (τ : Plane → ℝ) (P : Plane → Plane) (u : Plane)
    (hτ : DifferentiableAt ℝ τ u) (hP : DifferentiableAt ℝ P u)
    (he : ReturnEquation c τ P u) :
    density c (P u) * (fderiv ℝ P u).toLinearMap.det = density c u := by
  apply (show _ → density c (P u) * (fderiv ℝ P u).toLinearMap.det = density c u from
    by simpa only [density, chart, LinearMap.det_toMatrix'] using
      scaled_periodic_section_flux (base c) (e₁ c) (e₂ c) (winding c) τ P u hτ hP)
  filter_upwards [he] with v hv
  convert! hv using 1 <;> simp only [chart, Foundations.Dynamics.chart] <;> abel

theorem return_det_at_fixedPoint (c : Core) (τ : Plane → ℝ) (P : Plane → Plane) (u : Plane)
    (hτ : DifferentiableAt ℝ τ u) (hP : DifferentiableAt ℝ P u)
    (he : ReturnEquation c τ P u) (hfix : P u = u) (hρ : density c u ≠ 0) :
    (fderiv ℝ P u).toLinearMap.det = 1 := by
  have h := return_flux c τ P u hτ hP he
  rw [hfix] at h
  exact (mul_left_cancel₀ hρ) (h.trans (mul_one _).symm)

/-- The inverse Jacobian is derived from the actual inverse identity. -/
theorem straighten_inverse_det (c : Core) (a₀ : ℝ)
    (g : OpenPartialHomeomorph Plane Plane) (hg : (g : Plane → Plane) = straighten c a₀)
    (z : Plane) (hz : z ∈ g.target) (hi : DifferentiableAt ℝ g.symm z) :
    density c (g.symm z) * (fderiv ℝ g.symm z).toLinearMap.det = 1 := by
  have he : (straighten c a₀ ∘ g.symm) =ᶠ[𝓝 z] id := by
    change ∀ᶠ y in 𝓝 z, straighten c a₀ (g.symm y) = y
    rw [← hg]
    exact g.eventually_right_inverse hz
  have hd := he.fderiv_eq (𝕜 := ℝ)
  rw [fderiv_comp _ (straighten_analyticAt c a₀ (g.symm z)).differentiableAt hi,
    fderiv_id] at hd
  have hdet := congrArg (fun D : Plane →L[ℝ] Plane => D.toLinearMap.det) hd
  change ((fderiv ℝ (straighten c a₀) (g.symm z)).toLinearMap.comp
    (fderiv ℝ g.symm z).toLinearMap).det = (LinearMap.id : Plane →ₗ[ℝ] Plane).det at hdet
  rwa [LinearMap.det_comp, straighten_det, LinearMap.det_id] at hdet

def conjugatedReturn (c : Core) (a₀ : ℝ) (P : Plane → Plane)
    (g : OpenPartialHomeomorph Plane Plane) (z : Plane) : Plane :=
  straighten c a₀ (P (g.symm z))

theorem conjugatedReturn_analyticAt (c : Core) (a₀ : ℝ) (P : Plane → Plane)
    (g : OpenPartialHomeomorph Plane Plane) (z : Plane)
    (hP : AnalyticAt ℝ P (g.symm z)) (hi : AnalyticAt ℝ g.symm z) :
    AnalyticAt ℝ (conjugatedReturn c a₀ P g) z :=
  (straighten_analyticAt c a₀ (P (g.symm z))).comp
    (f := fun y => P (g.symm y)) (hP.comp hi)

theorem conjugatedReturn_det (c : Core) (a₀ : ℝ) (τ : Plane → ℝ) (P : Plane → Plane)
    (g : OpenPartialHomeomorph Plane Plane) (hg : (g : Plane → Plane) = straighten c a₀)
    (z : Plane) (hz : z ∈ g.target)
    (hτ : DifferentiableAt ℝ τ (g.symm z)) (hP : DifferentiableAt ℝ P (g.symm z))
    (hi : DifferentiableAt ℝ g.symm z) (he : ReturnEquation c τ P (g.symm z)) :
    (fderiv ℝ (conjugatedReturn c a₀ P g) z).toLinearMap.det = 1 := by
  have hc := (straighten_analyticAt c a₀ (P (g.symm z))).differentiableAt.hasFDerivAt.comp z
    (hP.hasFDerivAt.comp z hi.hasFDerivAt)
  rw [show fderiv ℝ (conjugatedReturn c a₀ P g) z =
    (fderiv ℝ (straighten c a₀) (P (g.symm z))).comp
      ((fderiv ℝ P (g.symm z)).comp (fderiv ℝ g.symm z)) from hc.fderiv]
  change ((fderiv ℝ (straighten c a₀) (P (g.symm z))).toLinearMap.comp
    ((fderiv ℝ P (g.symm z)).toLinearMap.comp (fderiv ℝ g.symm z).toLinearMap)).det = 1
  rw [LinearMap.det_comp, LinearMap.det_comp, straighten_det, ← mul_assoc,
    return_flux c τ P (g.symm z) hτ hP he]
  exact straighten_inverse_det c a₀ g hg z hz hi

/-- A determinant-one injective map preserves the restricted area measure. -/
theorem map_volume_of_det_one {F : Plane → Plane} {U : Set Plane}
    (hU : MeasurableSet U) (hF : ∀ z ∈ U, DifferentiableAt ℝ F z)
    (hdet : ∀ z ∈ U, (fderiv ℝ F z).toLinearMap.det = 1) (hinj : InjOn F U) :
    Measure.map F (volume.restrict U) = volume.restrict (F '' U) := by
  have hμ : (volume.restrict U).withDensity
      (fun z => ENNReal.ofReal |(fderiv ℝ F z).toLinearMap.det|) = volume.restrict U := by
    calc
      _ = (volume.restrict U).withDensity 1 := by
        apply withDensity_congr_ae
        filter_upwards [ae_restrict_mem hU] with z hz
        simp [hdet z hz]
      _ = _ := withDensity_one
  have hm := map_withDensity_abs_det_fderiv_eq_addHaar volume hU.nullMeasurableSet
    (fun z hz => (hF z hz).hasFDerivAt.hasFDerivWithinAt) hinj
  rw [hμ] at hm
  exact hm

theorem conjugatedReturn_map_volume (c : Core) (a₀ : ℝ) (τ : Plane → ℝ) (P : Plane → Plane)
    (g : OpenPartialHomeomorph Plane Plane) (hg : (g : Plane → Plane) = straighten c a₀)
    {U : Set Plane} (hU : MeasurableSet U) (hUt : U ⊆ g.target)
    (hτ : ∀ z ∈ U, DifferentiableAt ℝ τ (g.symm z))
    (hP : ∀ z ∈ U, DifferentiableAt ℝ P (g.symm z))
    (hi : ∀ z ∈ U, DifferentiableAt ℝ g.symm z)
    (he : ∀ z ∈ U, ReturnEquation c τ P (g.symm z))
    (hinj : InjOn (conjugatedReturn c a₀ P g) U) :
    Measure.map (conjugatedReturn c a₀ P g) (volume.restrict U) =
      volume.restrict (conjugatedReturn c a₀ P g '' U) := by
  apply map_volume_of_det_one hU _ _ hinj
  · intro z hz
    exact (straighten_analyticAt c a₀ (P (g.symm z))).differentiableAt.comp z
      ((hP z hz).comp z (hi z hz))
  · intro z hz
    exact conjugatedReturn_det c a₀ τ P g hg z (hUt hz) (hτ z hz) (hP z hz) (hi z hz) (he z hz)

end ABCFlow.KAM



/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMReturnFlux

/-! Actual flux-volume Jacobian for the KAM section flow-outs.
The change-of-variables results require injectivity of the flow-out on the
chosen domain. Establishing an embedded local suspension/tube is a separate
geometric obligation; this file never assumes an arbitrary rectangle already
produces an embedded tube on the torus.
-/

set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM

open Set MeasureTheory
open scoped Topology ContDiff

/-- Flow-out coordinates are (physical time, first section coordinate, second section coordinate). -/
def sectionPair : Space →L[ℝ] Plane :=
  ContinuousLinearMap.pi ![ContinuousLinearMap.proj 1, ContinuousLinearMap.proj 2]

def physicalFlowout (b e₁ e₂ : Space) (q : Space) : Space :=
  coverFlow (q 0) (Foundations.Dynamics.chart b e₁ e₂ (sectionPair q))

def physicalFlowoutDerivative (b e₁ e₂ : Space) (q : Space) : Space →L[ℝ] Space :=
  let x := Foundations.Dynamics.chart b e₁ e₂ (sectionPair q)
  ((ContinuousLinearMap.toSpanSingleton ℝ (field (coverFlow (q 0) x))).coprod
    (fderiv ℝ (coverFlow (q 0)) x)).comp
    ((ContinuousLinearMap.proj 0).prod
      ((Foundations.Dynamics.chartLinear e₁ e₂).comp sectionPair))

theorem physicalFlowout_hasFDerivAt (b e₁ e₂ : Space) (q : Space) :
    HasFDerivAt (physicalFlowout b e₁ e₂) (physicalFlowoutDerivative b e₁ e₂ q) q := by
  exact (coverFlow_hasStrictFDerivAt_joint _).hasFDerivAt.comp q
    ((ContinuousLinearMap.proj 0).hasFDerivAt.prodMk
      ((Foundations.Dynamics.chart_hasFDerivAt b e₁ e₂ (sectionPair q)).comp q
        sectionPair.hasFDerivAt))

theorem physicalFlowout_matrix (b e₁ e₂ : Space) (q : Space) :
    LinearMap.toMatrix' (physicalFlowoutDerivative b e₁ e₂ q).toLinearMap =
      Foundations.Dynamics.columns3
        (field (physicalFlowout b e₁ e₂ q))
        (flowDerivative (q 0) (Foundations.Dynamics.chart b e₁ e₂ (sectionPair q)) e₁)
        (flowDerivative (q 0) (Foundations.Dynamics.chart b e₁ e₂ (sectionPair q)) e₂) := by
  ext i j
  fin_cases j <;> simp [physicalFlowoutDerivative, physicalFlowout, sectionPair,
    Foundations.Dynamics.columns3, Foundations.Dynamics.chartLinear,
    LinearMap.toMatrix'_apply, flowDerivative]

theorem physicalFlowout_det (b e₁ e₂ : Space) (q : Space) :
    (fderiv ℝ (physicalFlowout b e₁ e₂) q).toLinearMap.det =
      Foundations.Dynamics.flux field (Foundations.Dynamics.chart b e₁ e₂ (sectionPair q)) e₁ e₂ := by
  rw [(physicalFlowout_hasFDerivAt b e₁ e₂ q).fderiv, ← LinearMap.det_toMatrix',
    physicalFlowout_matrix]
  exact coverFlow_flux _ e₁ e₂ (q 0)

/-- Actual flow-out in the spatially scaled certificate coordinates. -/
def flowout (c : Core) (q : Space) : Space := scaledFlow (q 0) (chart c (sectionPair q))

theorem flowout_eq_scaled (c : Core) (q : Space) :
    flowout c q = Real.pi⁻¹ • physicalFlowout (Real.pi • base c)
      (Real.pi • e₁ c) (Real.pi • e₂ c) q := by
  simp only [flowout, scaledFlow, physicalFlowout, scaled_chart, chart]

theorem flowout_differentiableAt (c : Core) (q : Space) :
    DifferentiableAt ℝ (flowout c) q := by
  have h := (physicalFlowout_hasFDerivAt (Real.pi • base c)
    (Real.pi • e₁ c) (Real.pi • e₂ c) q).const_smul Real.pi⁻¹
  have he : flowout c = Real.pi⁻¹ • physicalFlowout (Real.pi • base c)
      (Real.pi • e₁ c) (Real.pi • e₂ c) := funext (flowout_eq_scaled c)
  rw [he]
  exact h.differentiableAt

theorem flowout_det (c : Core) (q : Space) :
    (fderiv ℝ (flowout c) q).toLinearMap.det = density c (sectionPair q) := by
  let b := Real.pi • base c
  let v := Real.pi • e₁ c
  let w := Real.pi • e₂ c
  have hd := (physicalFlowout_hasFDerivAt b v w q).const_smul Real.pi⁻¹
  have he : fderiv ℝ (flowout c) q = Real.pi⁻¹ • physicalFlowoutDerivative b v w q := by
    have hf : flowout c = Real.pi⁻¹ • physicalFlowout b v w := funext (flowout_eq_scaled c)
    rw [hf]
    exact hd.fderiv
  rw [he, ← LinearMap.det_toMatrix']
  have hm : LinearMap.toMatrix' (Real.pi⁻¹ • physicalFlowoutDerivative b v w q).toLinearMap =
      Real.pi⁻¹ • LinearMap.toMatrix' (physicalFlowoutDerivative b v w q).toLinearMap := by
    ext i j
    simp [LinearMap.toMatrix'_apply]
  rw [hm, Matrix.det_smul, Fintype.card_fin, LinearMap.det_toMatrix']
  rw [← (physicalFlowout_hasFDerivAt b v w q).fderiv, physicalFlowout_det]
  dsimp [b, v, w]
  rw [scaled_chart, physical_flux_eq_scaled]
  change Real.pi⁻¹ ^ 3 * (Real.pi ^ 3 * density c (sectionPair q)) = _
  field_simp

/-- Exact Lebesgue volume of any injective measurable flow-out domain. -/
theorem volume_flowout (c : Core) {S : Set Space} (hS : MeasurableSet S)
    (hinj : InjOn (flowout c) S) (hpos : ∀ q ∈ S, 0 ≤ density c (sectionPair q)) :
    volume (flowout c '' S) = ∫⁻ q in S, ENNReal.ofReal (density c (sectionPair q)) := by
  have h := lintegral_abs_det_fderiv_eq_addHaar_image volume hS
    (fun q _ => (flowout_differentiableAt c q).hasFDerivAt.hasFDerivWithinAt) hinj
  rw [← h]
  apply lintegral_congr_ae
  filter_upwards [ae_restrict_mem hS] with q hq
  change ENNReal.ofReal |(fderiv ℝ (flowout c) q).toLinearMap.det| = _
  rw [flowout_det, abs_of_nonneg (hpos q hq)]

/-- A positive uniform section-flux bound yields a quantitative volume bound,
provided the flow-out domain is injective. -/
theorem volume_flowout_lower_bound (c : Core) {S : Set Space} (hS : MeasurableSet S)
    (hinj : InjOn (flowout c) S) (r : ℝ) (hr : 0 ≤ r)
    (hρ : ∀ q ∈ S, r ≤ density c (sectionPair q)) :
    ENNReal.ofReal r * volume S ≤ volume (flowout c '' S) := by
  rw [volume_flowout c hS hinj (fun q hq => hr.trans (hρ q hq))]
  calc
    _ = ∫⁻ _q in S, ENNReal.ofReal r := by simp
    _ ≤ _ := lintegral_mono_ae (by
      filter_upwards [ae_restrict_mem hS] with q hq
      exact ENNReal.ofReal_le_ofReal (hρ q hq))

end ABCFlow.KAM


/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMShortFlowBox
import ABCFlow.KAMPhysicalSection
import ABCFlow.KAMLocalDeckSheet
import Mathlib.Topology.Algebra.ConstMulAction

/-! Local openness and injection for the actual physical-time section
flowout. The only transversality premise is the actual nonzero flux density.
Spatial pi scaling and the quotient projection are retained literally. -/
set_option autoImplicit false
noncomputable section
open Set Filter Topology
open scoped Topology
namespace ABCFlow.KAM

theorem analytic_open_chart_of_det {f : Space → Space} {q : Space}
    (hf : AnalyticAt ℝ f q) (hd : (fderiv ℝ f q).toLinearMap.det ≠ 0) :
    ∃ e : OpenPartialHomeomorph Space Space, (e : Space → Space) = f ∧ q ∈ e.source := by
  have hu : IsUnit (fderiv ℝ f q).toLinearMap.det := isUnit_iff_ne_zero.mpr hd
  let A : Space ≃L[ℝ] Space := (LinearMap.equivOfIsUnitDet hu).toContinuousLinearEquiv
  have hA : (A : Space →L[ℝ] Space) = fderiv ℝ f q := by
    apply ContinuousLinearMap.ext
    intro v
    change (LinearMap.equivOfIsUnitDet hu) v = (fderiv ℝ f q) v
    exact LinearMap.equivOfIsUnitDet_apply hu v
  have hs : HasStrictFDerivAt f (A : Space →L[ℝ] Space) q := by
    rw [hA]
    exact hf.hasStrictFDerivAt
  exact ⟨hs.toOpenPartialHomeomorph f,rfl,hs.mem_toOpenPartialHomeomorph_source⟩

theorem flowout_local_open_chart (c : Core) (u : Plane) (hu : density c u ≠ 0) :
    ∃ e : OpenPartialHomeomorph Space Space,
      (e : Space → Space) = flowout c ∧ Fin.cons 0 u ∈ e.source := by
  apply analytic_open_chart_of_det (flowout_analyticAt c _)
  simpa only [flowout_det,sectionPair_cons] using hu

def sectionFlowMap (c : Core) (p : ℝ × Plane) : Torus :=
  torusFlow p.1 (physicalSection c p.2)

theorem sectionFlowMap_cover (c : Core) (p : ℝ × Plane) :
    sectionFlowMap c p = project (Real.pi • flowout c (Fin.cons p.1 p.2)) := by
  simp only [sectionFlowMap,flowout,Fin.cons_zero,sectionPair_cons,
    pi_smul_scaledFlow,physicalSection,torusFlow_project]

theorem sectionFlowMap_map_nhds (c : Core) (u : Plane) (hu : density c u ≠ 0) :
    Filter.map (sectionFlowMap c) (𝓝 (0,u)) = 𝓝 (physicalSection c u) := by
  let J : (ℝ × Plane) ≃L[ℝ] Space := Fin.consEquivL ℝ (fun _ : Fin 3 => ℝ)
  let P : Space ≃ₜ Space := Homeomorph.smulOfNeZero Real.pi Real.pi_ne_zero
  obtain ⟨e,he,hsource⟩ := flowout_local_open_chart c u hu
  have hemap : Filter.map (flowout c) (𝓝 (J (0,u))) = 𝓝 (flowout c (J (0,u))) := by
    change Filter.map (flowout c) (𝓝 (Fin.cons 0 u)) = 𝓝 (flowout c (Fin.cons 0 u))
    simpa only [he] using e.map_nhds_eq hsource
  have hfactor : sectionFlowMap c = project ∘ P ∘ flowout c ∘ J := by
    funext p
    exact sectionFlowMap_cover c p
  calc
    Filter.map (sectionFlowMap c) (𝓝 (0,u)) =
        Filter.map project (Filter.map P (Filter.map (flowout c)
          (Filter.map J (𝓝 (0,u))))) := by
      rw [Filter.map_map,Filter.map_map,Filter.map_map]
      rw [hfactor]
      rfl
    _ = 𝓝 (project (P (flowout c (J (0,u))))) := by
      rw [J.map_nhds_eq,hemap,P.map_nhds_eq]
      exact project_openQuotient.isOpenMap.map_nhds_eq project_continuous.continuousAt
    _ = 𝓝 (physicalSection c u) := by
      change 𝓝 (project (Real.pi • flowout c (Fin.cons 0 u))) = 𝓝 (physicalSection c u)
      have h := sectionFlowMap_cover c (0,u)
      simpa only [sectionFlowMap,Flow.map_zero_apply] using congrArg nhds h.symm

theorem sectionFlowMap_image_nhds (c : Core) (u : Plane) (hu : density c u ≠ 0)
    {O : Set (ℝ × Plane)} (hO : O ∈ 𝓝 (0,u)) :
    sectionFlowMap c '' O ∈ 𝓝 (physicalSection c u) := by
  rw [← sectionFlowMap_map_nhds c u hu]
  exact Filter.image_mem_map hO

theorem sectionFlowMap_injective_nhds (c : Core) (u : Plane) (hu : density c u ≠ 0) :
    ∃ O : Set (ℝ × Plane), IsOpen O ∧ (0,u) ∈ O ∧ InjOn (sectionFlowMap c) O := by
  let J : (ℝ × Plane) ≃L[ℝ] Space := Fin.consEquivL ℝ (fun _ : Fin 3 => ℝ)
  let P : Space ≃ₜ Space := Homeomorph.smulOfNeZero Real.pi Real.pi_ne_zero
  obtain ⟨e,he,hsource⟩ := flowout_local_open_chart c u hu
  obtain ⟨W,hW,hcenter,hinjW⟩ := exists_project_injective_open_nhds (P (flowout c (J (0,u))))
  have hflow : Continuous (flowout c) := continuous_iff_continuousAt.mpr
    (fun q => (flowout_analyticAt c q).continuousAt)
  let O := (J ⁻¹' e.source) ∩ ((P ∘ flowout c ∘ J) ⁻¹' W)
  have hO : IsOpen O := (e.open_source.preimage J.continuous).inter
    (hW.preimage (P.continuous.comp (hflow.comp J.continuous)))
  refine ⟨O,hO,⟨hsource,hcenter⟩,?_⟩
  intro p hp q hq hpq
  have hproj : project (P (flowout c (J p))) = project (P (flowout c (J q))) := by
    change project (Real.pi • flowout c (Fin.cons p.1 p.2)) =
      project (Real.pi • flowout c (Fin.cons q.1 q.2))
    simpa only [sectionFlowMap_cover] using hpq
  have hcover := P.injective (hinjW hp.2 hq.2 hproj)
  apply J.injective
  apply e.injOn hp.1 hq.1
  rw [he]
  exact hcover

end ABCFlow.KAM

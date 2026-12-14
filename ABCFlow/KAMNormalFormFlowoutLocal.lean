/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMSectionOpenChart
import ABCFlow.PhysicalFlowoutOpenChart
import ABCFlow.GenericFilledFlowoutNeighborhood

/-! Local ambient gates for the actual physical flowout in the retained
normal-form coordinates. Transversality is measured at the same section
point, with no change of physical time or normal-form chart. -/
set_option autoImplicit false
noncomputable section
open Set Filter Topology
open scoped Topology
namespace ABCFlow.KAM.NormalFormChartNeighborhood
variable {c : Core} {m : Plane} {T : ℝ}
  {N : AnalyticAreaReturnNeighborhood c m T} {z : ℂ} {H I K : ℂ → ℂ}
  (C : NormalFormChartNeighborhood N z H I K)

theorem physical_section_continuousAt {w : ℂ} (hw : w ∈ C.domain) :
    ContinuousAt (fun v => physicalSection c (N.normalFormSectionChart z H v)) w :=
  (physicalSection_continuous c).continuousAt.comp (C.section_analytic w hw).continuousAt

theorem normalForm_flowout_map_nhds {w : ℂ} (hw : w ∈ C.domain)
    (hd : density c (N.normalFormSectionChart z H w) ≠ 0) :
    Filter.map (coordinateFlowout (fun v => physicalSection c (N.normalFormSectionChart z H v)))
      (𝓝 (0,w)) = 𝓝 (physicalSection c (N.normalFormSectionChart z H w)) := by
  obtain ⟨e,he,hs⟩ := C.section_local_open_chart hw
  let J := (OpenPartialHomeomorph.refl ℝ).prod e
  have hp : (0,w) ∈ J.source := ⟨mem_univ _,hs⟩
  have hJ : Filter.map (fun p : ℝ × ℂ => (p.1,N.normalFormSectionChart z H p.2))
      (𝓝 (0,w)) = 𝓝 (0,N.normalFormSectionChart z H w) := by
    have hm := J.map_nhds_eq hp
    change Filter.map (fun p : ℝ × ℂ => (p.1,e p.2)) (𝓝 (0,w)) = 𝓝 (0,e w) at hm
    rw [he] at hm
    exact hm
  have hfactor : coordinateFlowout (fun v => physicalSection c (N.normalFormSectionChart z H v)) =
      sectionFlowMap c ∘ (fun p : ℝ × ℂ => (p.1,N.normalFormSectionChart z H p.2)) := rfl
  rw [hfactor,← Filter.map_map,hJ]
  exact sectionFlowMap_map_nhds c _ hd

theorem normalForm_flowout_image_nhds {w : ℂ} (hw : w ∈ C.domain)
    (hd : density c (N.normalFormSectionChart z H w) ≠ 0)
    {O : Set (ℝ × ℂ)} (hO : O ∈ 𝓝 (0,w)) :
    coordinateFlowout (fun v => physicalSection c (N.normalFormSectionChart z H v)) '' O ∈
      𝓝 (physicalSection c (N.normalFormSectionChart z H w)) := by
  rw [← C.normalForm_flowout_map_nhds hw hd]
  exact Filter.image_mem_map hO

theorem normalForm_flowout_injective_nhds {w : ℂ} (hw : w ∈ C.domain)
    (hd : density c (N.normalFormSectionChart z H w) ≠ 0) :
    ∃ O ∈ 𝓝 (0,w),
      InjOn (coordinateFlowout (fun v => physicalSection c (N.normalFormSectionChart z H v))) O := by
  obtain ⟨V,hVo,hV,hVi⟩ := sectionFlowMap_injective_nhds c _ hd
  let J : ℝ × ℂ → ℝ × Plane := fun p => (p.1,N.normalFormSectionChart z H p.2)
  have hchart : ContinuousAt (fun p : ℝ × ℂ => N.normalFormSectionChart z H p.2) (0,w) :=
    (C.section_analytic w hw).continuousAt.comp_of_eq continuous_snd.continuousAt rfl
  have hJ : ContinuousAt J (0,w) :=
    continuous_fst.continuousAt.prodMk hchart
  let O := ((univ : Set ℝ) ×ˢ C.domain) ∩ (J ⁻¹' V)
  have hO : O ∈ 𝓝 (0,w) := inter_mem
    (prod_mem_nhds Filter.univ_mem (C.isOpen.mem_nhds hw))
    (hJ.preimage_mem_nhds (hVo.mem_nhds hV))
  refine ⟨O,hO,?_⟩
  intro p hp q hq heq
  have htuple : J p = J q := hVi hp.2 hq.2 heq
  apply Prod.ext
  · exact congrArg (fun r : ℝ × Plane => r.1) htuple
  · exact C.section_injOn hp.1.2 hq.1.2 (congrArg (fun r : ℝ × Plane => r.2) htuple)

end ABCFlow.KAM.NormalFormChartNeighborhood

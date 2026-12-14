/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnalyticLeftInverseOpen
import ABCFlow.KAMNormalFormReturnChart

/-! The retained normal-form section chart is locally open at every point
of its actual domain. Its existing analytic left inverse supplies the full
rank hypothesis; no replacement chart or return germ is selected. -/
set_option autoImplicit false
noncomputable section
open Set Filter Topology
open scoped Topology
namespace ABCFlow.KAM.NormalFormChartNeighborhood
variable {c : Core} {m : Plane} {T : ℝ}
  {N : AnalyticAreaReturnNeighborhood c m T} {z : ℂ} {H I K : ℂ → ℂ}
  (C : NormalFormChartNeighborhood N z H I K)

theorem section_local_open_chart {w : ℂ} (hw : w ∈ C.domain) :
    ∃ e : OpenPartialHomeomorph ℂ Plane,
      (e : ℂ → Plane) = N.normalFormSectionChart z H ∧ w ∈ e.source := by
  refine analytic_openPartialHomeomorph_of_leftInverse
    (g := N.normalFormSectionInverse z I) ?_ (C.section_analytic w hw)
    (C.inverse_section_analytic w hw).differentiableAt ?_
  · simp only [Plane,Complex.finrank_real_complex,Module.finrank_pi,Fintype.card_fin]
  · filter_upwards [C.isOpen.mem_nhds hw] with v hv
    exact C.left_inverse v hv

theorem section_map_nhds {w : ℂ} (hw : w ∈ C.domain) :
    Filter.map (N.normalFormSectionChart z H) (𝓝 w) =
      𝓝 (N.normalFormSectionChart z H w) := by
  refine analytic_map_nhds_of_leftInverse
    (g := N.normalFormSectionInverse z I) ?_ (C.section_analytic w hw)
    (C.inverse_section_analytic w hw).differentiableAt ?_
  · simp only [Plane,Complex.finrank_real_complex,Module.finrank_pi,Fintype.card_fin]
  · filter_upwards [C.isOpen.mem_nhds hw] with v hv
    exact C.left_inverse v hv

theorem section_image_nhds {w : ℂ} (hw : w ∈ C.domain)
    {U : Set ℂ} (hU : U ∈ 𝓝 w) :
    N.normalFormSectionChart z H '' U ∈ 𝓝 (N.normalFormSectionChart z H w) := by
  rw [← C.section_map_nhds hw]
  exact Filter.image_mem_map hU

theorem section_image_open {U : Set ℂ} (hU : IsOpen U) (hsub : U ⊆ C.domain) :
    IsOpen (N.normalFormSectionChart z H '' U) := by
  apply isOpen_iff_mem_nhds.mpr
  rintro _ ⟨w,hw,rfl⟩
  exact C.section_image_nhds (hsub hw) (hU.mem_nhds hw)

end ABCFlow.KAM.NormalFormChartNeighborhood

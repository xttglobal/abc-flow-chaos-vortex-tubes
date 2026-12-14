/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.GenericFilledFlowoutNeighborhood

/-! A boundary exclusion principle. Localization must concern the entire set
S; local injectivity alone does not exclude unrelated sheets of S. -/
set_option autoImplicit false
noncomputable section
open Set Filter Topology
open scoped Topology
namespace ABCFlow

theorem flowout_not_mem_interior_of_localization
    {E Y : Type*} [TopologicalSpace E] [TopologicalSpace Y]
    {Φ : ℝ × E → Y} {B : Set E} {S : Set Y} {w : E}
    (hw : w ∉ interior B) (hΦ : ContinuousAt (fun v => Φ (0,v)) w)
    {O : Set (ℝ × E)} (hO : O ∈ 𝓝 (0,w)) (hinj : InjOn Φ O)
    {V : Set Y} (hV : V ∈ 𝓝 (Φ (0,w)))
    (hloc : V ∩ S ⊆ Φ '' (O ∩ (univ ×ˢ B))) :
    Φ (0,w) ∉ interior S := by
  intro hS
  apply hw
  apply mem_interior_iff_mem_nhds.mpr
  have hnear : ∀ᶠ v in 𝓝 w, Φ (0,v) ∈ V ∩ S :=
    hΦ.eventually_mem (inter_mem hV (mem_interior_iff_mem_nhds.mp hS))
  have hzero : Continuous (fun v : E => ((0 : ℝ),v)) :=
    continuous_const.prodMk continuous_id
  have hsource : ∀ᶠ v in 𝓝 w, ((0 : ℝ),v) ∈ O :=
    hzero.continuousAt.eventually_mem hO
  filter_upwards [hnear,hsource] with v hv hov
  obtain ⟨p,hp,he⟩ := hloc hv
  have hpe : p = (0,v) := hinj hp.1 hov he
  simpa only [hpe] using hp.2.2

namespace CompactReturnData
variable {B E : Type*} [TopologicalSpace B] [TopologicalSpace E] [CompactSpace B]
  (D : CompactReturnData B) (χ : B → E) (j : E → Torus)

theorem point_not_mem_interior_of_coordinate_boundary
    (hp : ∀ x, D.point x = j (χ x)) (hχ : Continuous χ) (x : B)
    (hx : χ x ∉ interior (range χ)) (hj : ContinuousAt j (χ x))
    {O : Set (ℝ × E)} (hO : O ∈ 𝓝 (0,χ x))
    (hinj : InjOn (coordinateFlowout j) O) : D.point x ∉ interior D.flowTube := by
  obtain ⟨V,hV,hloc⟩ := D.coordinateFlowout_zero_neighborhood χ j hp hχ x hO
  have hpoint : coordinateFlowout j (0,χ x) = D.point x := by
    simp only [coordinateFlowout,Flow.map_zero_apply,← hp]
  rw [← hpoint] at hV ⊢
  apply flowout_not_mem_interior_of_localization hx ?_ hO hinj hV hloc
  simpa only [coordinateFlowout,Flow.map_zero_apply] using hj

end CompactReturnData
end ABCFlow

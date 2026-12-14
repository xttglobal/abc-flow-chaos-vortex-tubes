/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FilledBoundaryNotInterior

/-! Ambient interior/frontier of a full compact return tube, from explicit
local openness and injection in section coordinates. Seam localization is
proved in the imported module, rather than assumed for a local piece. -/
set_option autoImplicit false
noncomputable section
open Set Filter Topology
open scoped Topology
namespace ABCFlow.CompactReturnData
variable {B : Type*} [TopologicalSpace B] [CompactSpace B] (D : CompactReturnData B)

theorem flow_mem_interior_iff (t : ℝ) (y : Torus) :
    torusFlow t y ∈ interior D.flowTube ↔ y ∈ interior D.flowTube := by
  let e := torusFlow.toHomeomorph t
  have heS : e '' D.flowTube = D.flowTube := D.flowTube_image_eq t
  have hpre : e ⁻¹' D.flowTube = D.flowTube := by
    calc
      e ⁻¹' D.flowTube = e ⁻¹' (e '' D.flowTube) := congrArg (fun U => e ⁻¹' U) heS.symm
      _ = D.flowTube := e.preimage_image _
  change y ∈ e ⁻¹' interior D.flowTube ↔ y ∈ interior D.flowTube
  rw [e.preimage_interior,hpre]

theorem flow_mem_frontier_iff (t : ℝ) (y : Torus) :
    torusFlow t y ∈ frontier D.flowTube ↔ y ∈ frontier D.flowTube := by
  let e := torusFlow.toHomeomorph t
  have heS : e '' D.flowTube = D.flowTube := D.flowTube_image_eq t
  have hpre : e ⁻¹' D.flowTube = D.flowTube := by
    calc
      e ⁻¹' D.flowTube = e ⁻¹' (e '' D.flowTube) := congrArg (fun U => e ⁻¹' U) heS.symm
      _ = D.flowTube := e.preimage_image _
  change y ∈ e ⁻¹' frontier D.flowTube ↔ y ∈ frontier D.flowTube
  rw [e.preimage_frontier,hpre]

variable {E : Type*} [TopologicalSpace E] (χ : B → E) (j : E → Torus)
  (hp : ∀ x, D.point x = j (χ x))
include hp

theorem point_mem_interior_of_coordinate_interior (x : B)
    (hx : χ x ∈ interior (range χ))
    (hopen : Filter.map (coordinateFlowout j) (𝓝 (0,χ x)) = 𝓝 (D.point x)) :
    D.point x ∈ interior D.flowTube := by
  have hU : (univ : Set ℝ) ×ˢ range χ ∈ 𝓝 (0,χ x) :=
    prod_mem_nhds Filter.univ_mem (mem_interior_iff_mem_nhds.mp hx)
  have himage : coordinateFlowout j '' (univ ×ˢ range χ) ∈ 𝓝 (D.point x) := by
    rw [← hopen]
    exact Filter.image_mem_map hU
  apply mem_interior_iff_mem_nhds.mpr
  apply Filter.mem_of_superset himage
  rintro _ ⟨⟨t,w⟩,⟨_,⟨b,rfl⟩⟩,rfl⟩
  exact D.coordinateFlowout_mem χ j hp t b

variable (hχ : Continuous χ) (hj : ∀ x, ContinuousAt j (χ x))
  (hinj : ∀ x, ∃ O ∈ 𝓝 (0,χ x), InjOn (coordinateFlowout j) O)
  (hopen : ∀ x, χ x ∈ interior (range χ) →
    Filter.map (coordinateFlowout j) (𝓝 (0,χ x)) = 𝓝 (D.point x))
include hχ hj hinj hopen

theorem point_mem_interior_iff (x : B) :
    D.point x ∈ interior D.flowTube ↔ χ x ∈ interior (range χ) := by
  constructor
  · intro hx
    by_contra hnot
    obtain ⟨O,hO,hOi⟩ := hinj x
    exact D.point_not_mem_interior_of_coordinate_boundary χ j hp hχ x hnot (hj x) hO hOi hx
  · intro hx
    exact D.point_mem_interior_of_coordinate_interior χ j hp x hx (hopen x hx)

theorem stripPoint_mem_interior_iff (p : D.closedStrip) :
    D.stripPoint p ∈ interior D.flowTube ↔ χ p.val.1 ∈ interior (range χ) := by
  change torusFlow p.val.2 (D.point p.val.1) ∈ interior D.flowTube ↔ _
  rw [D.flow_mem_interior_iff]
  exact D.point_mem_interior_iff χ j hp hχ hj hinj hopen p.val.1

theorem stripPoint_mem_frontier_iff (p : D.closedStrip) :
    D.stripPoint p ∈ frontier D.flowTube ↔ χ p.val.1 ∈ frontier (range χ) := by
  rw [mem_frontier_iff_notMem_interior (show D.stripPoint p ∈ D.flowTube from ⟨p,rfl⟩),
    mem_frontier_iff_notMem_interior (show χ p.val.1 ∈ range χ from ⟨p.val.1,rfl⟩)]
  exact not_congr (D.stripPoint_mem_interior_iff χ j hp hχ hj hinj hopen p)

theorem frontier_eq_coordinate_frontier_strip_image :
    frontier D.flowTube = D.stripPoint ''
      {p : D.closedStrip | χ p.val.1 ∈ frontier (range χ)} := by
  apply Subset.antisymm
  · intro y hy
    obtain ⟨p,rfl⟩ := D.flowTube_compact.isClosed.frontier_subset hy
    exact ⟨p,(D.stripPoint_mem_frontier_iff χ j hp hχ hj hinj hopen p).mp hy,rfl⟩
  · rintro _ ⟨p,hpmem,rfl⟩
    exact (D.stripPoint_mem_frontier_iff χ j hp hχ hj hinj hopen p).mpr hpmem

theorem interior_eq_coordinate_interior_strip_image :
    interior D.flowTube = D.stripPoint ''
      {p : D.closedStrip | χ p.val.1 ∈ interior (range χ)} := by
  apply Subset.antisymm
  · intro y hy
    obtain ⟨p,rfl⟩ := (show y ∈ D.flowTube from interior_subset hy)
    exact ⟨p,(D.stripPoint_mem_interior_iff χ j hp hχ hj hinj hopen p).mp hy,rfl⟩
  · rintro _ ⟨p,hpmem,rfl⟩
    exact (D.stripPoint_mem_interior_iff χ j hp hχ hj hinj hopen p).mpr hpmem

end ABCFlow.CompactReturnData

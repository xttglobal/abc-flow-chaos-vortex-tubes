/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMSolidProduct
import ABCFlow.KAMNormalFormFlowoutLocal
import ABCFlow.GenericAmbientTubeClassification

/-! Actual ambient frontier and core interior of the same physical solid
filling. Full frontier identification retains a whole-filling density gate;
the core-interior theorem requires nonzero density only at the core. -/
set_option autoImplicit false
noncomputable section
open Set Filter Topology
open scoped Topology
namespace ABCFlow.KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm DiscGeometry
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable {ρ ω : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {V : Set (ℂ × ℂ)}
variable (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V)

theorem phase_disc_coordinate_range (hρ : 0 < ρ) :
    range (fun x : Disc => (L.phaseDiscHomeomorph hρ x : ℂ)) = L.physicalClosedDisc ρ := by
  apply Subset.antisymm
  · rintro _ ⟨x,rfl⟩
    exact (L.phaseDiscHomeomorph hρ x).property
  · intro w hw
    obtain ⟨x,hx⟩ := (L.phaseDiscHomeomorph hρ).surjective ⟨w,hw⟩
    exact ⟨x,congrArg Subtype.val hx⟩

theorem phase_disc_coordinate_frontier_iff (hρ : 0 < ρ) (x : Disc) :
    (L.phaseDiscHomeomorph hρ x : ℂ) ∈ frontier (L.physicalClosedDisc ρ) ↔
      x ∈ range boundary := by
  rw [L.physical_closed_disc_frontier hρ]
  constructor
  · rintro ⟨w,hw⟩
    refine ⟨w,(L.phaseDiscHomeomorph hρ).injective (Subtype.ext ?_)⟩
    exact (L.phase_disc_homeomorph_boundary hρ w).trans hw
  · rintro ⟨w,rfl⟩
    exact ⟨w,(L.phase_disc_homeomorph_boundary hρ w).symm⟩

variable (R : LocalDiscReturnNeighborhood N) (hρ : 0 < ρ)
variable (e : OpenPartialHomeomorph ℂ ℂ) (he : (e : ℂ → ℂ) = K) (hzero : K 0 = 0)
variable (hs : L.physicalClosedDisc ρ ⊆ e.source) (hdom : L.physicalClosedDisc ρ ⊆ C.domain)
variable (hR : C.sectionFilledDisc L ⊆ R.domain)

theorem filled_return_frontier
    (hdensity : ∀ w ∈ L.physicalClosedDisc ρ, density c (N.normalFormSectionChart z H w) ≠ 0) :
    frontier (C.filledReturnData L R hρ e he hzero hs hdom hR).flowTube =
      (C.circleReturnData L R hρ.ne' (C.filled_circle_chart L hρ hdom)
        (C.filled_circle_return L R hρ hR)).flowTube := by
  let D := C.filledReturnData L R hρ e he hzero hs hdom hR
  let χ : Disc → ℂ := fun x => (L.phaseDiscHomeomorph hρ x : ℂ)
  let j : ℂ → Torus := fun w => physicalSection c (N.normalFormSectionChart z H w)
  have hp : ∀ x, D.point x = j (χ x) := fun _ => rfl
  have hχ : Continuous χ := continuous_subtype_val.comp (L.phaseDiscHomeomorph hρ).continuous
  have hj (x : Disc) : ContinuousAt j (χ x) :=
    C.physical_section_continuousAt (hdom (L.phaseDiscHomeomorph hρ x).property)
  have hinj (x : Disc) : ∃ O ∈ 𝓝 (0,χ x), InjOn (coordinateFlowout j) O :=
    C.normalForm_flowout_injective_nhds (hdom (L.phaseDiscHomeomorph hρ x).property)
      (hdensity _ (L.phaseDiscHomeomorph hρ x).property)
  have hopen (x : Disc) (_hx : χ x ∈ interior (range χ)) :
      Filter.map (coordinateFlowout j) (𝓝 (0,χ x)) = 𝓝 (D.point x) :=
    C.normalForm_flowout_map_nhds (hdom (L.phaseDiscHomeomorph hρ x).property)
      (hdensity _ (L.phaseDiscHomeomorph hρ x).property)
  have hboundary : frontier D.flowTube = D.stripPoint '' {p | p.val.1 ∈ range boundary} := by
    rw [D.frontier_eq_coordinate_frontier_strip_image χ j hp hχ hj hinj hopen]
    congr 1
    ext p
    change χ p.val.1 ∈ frontier (range χ) ↔ p.val.1 ∈ range boundary
    rw [show range χ = L.physicalClosedDisc ρ from phase_disc_coordinate_range L hρ]
    exact phase_disc_coordinate_frontier_iff L hρ p.val.1
  exact hboundary.trans (CompactReturnData.boundary_strip_image_eq_circle_tube D _
    (C.filled_return_point_boundary L R hρ e he hzero hs hdom hR)
    (C.filled_return_roof_boundary L R hρ e he hzero hs hdom hR))

theorem solid_torus_frontier
    (hdensity : ∀ w ∈ L.physicalClosedDisc ρ, density c (N.normalFormSectionChart z H w) ≠ 0) :
    frontier (range (C.solidTorusEmbedding L R hρ e he hzero hs hdom hR)) =
      (C.circleReturnData L R hρ.ne' (C.filled_circle_chart L hρ hdom)
        (C.filled_circle_return L R hρ hR)).flowTube := by
  rw [C.solid_torus_embedding_range,← C.filled_return_flowTube L R hρ e he hzero hs hdom hR]
  exact C.filled_return_frontier L R hρ e he hzero hs hdom hR hdensity

theorem filled_return_core_interior (hcore : density c m ≠ 0) :
    physicalSection c m ∈ interior (C.filledReturnData L R hρ e he hzero hs hdom hR).flowTube := by
  let D := C.filledReturnData L R hρ e he hzero hs hdom hR
  let χ : Disc → ℂ := fun x => (L.phaseDiscHomeomorph hρ x : ℂ)
  let j : ℂ → Torus := fun w => physicalSection c (N.normalFormSectionChart z H w)
  have hp : ∀ x, D.point x = j (χ x) := fun _ => rfl
  have hzeroχ : χ DiscGeometry.center = 0 := L.phase_disc_homeomorph_zero hρ
  have hx : χ DiscGeometry.center ∈ interior (range χ) := by
    rw [show range χ = L.physicalClosedDisc ρ from phase_disc_coordinate_range L hρ,hzeroχ]
    exact L.zero_mem_physical_closed_disc_interior hρ
  have hopen : Filter.map (coordinateFlowout j) (𝓝 (0,χ DiscGeometry.center)) =
      𝓝 (D.point DiscGeometry.center) := by
    rw [hp,hzeroχ]
    apply C.normalForm_flowout_map_nhds C.zero_mem
    rwa [C.section_zero]
  have h := D.point_mem_interior_of_coordinate_interior χ j hp DiscGeometry.center hx hopen
  change (C.filledReturnData L R hρ e he hzero hs hdom hR).point DiscGeometry.center ∈
    interior (C.filledReturnData L R hρ e he hzero hs hdom hR).flowTube at h
  rw [C.filled_return_point_center] at h
  exact h

theorem solid_torus_core_orbit_interior (hcore : density c m ≠ 0) :
    range (fun t : ℝ => torusFlow t (physicalSection c m)) ⊆
      interior (range (C.solidTorusEmbedding L R hρ e he hzero hs hdom hR)) := by
  rw [C.solid_torus_embedding_range,← C.filled_return_flowTube L R hρ e he hzero hs hdom hR]
  rintro _ ⟨t,rfl⟩
  apply ((C.filledReturnData L R hρ e he hzero hs hdom hR).flow_mem_interior_iff t _).mpr
  exact C.filled_return_core_interior L R hρ e he hzero hs hdom hR hcore

end ABCFlow.KAM.NormalFormChartNeighborhood

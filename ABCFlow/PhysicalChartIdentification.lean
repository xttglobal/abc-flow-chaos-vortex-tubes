/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.EventMapLargeBox
import ABCFlow.LargeChartInjectivity
import ABCFlow.ConditionalPhysicalHyperbolicity

/-! Exact identification of the chart-defined and physical torus-defined
return systems and their flow tubes. Existing whole-cell position certificates
exclude hidden deck translations, without any cone-enclosure hypothesis. -/
set_option autoImplicit false
set_option maxHeartbeats 400000
namespace ABCFlow
open Set

theorem certified_map_eq_of_project (e : Fin 9) (u v : HSet.square)
    (h : rectanglePoint (Geometry.target e) (certifiedLegData.map e u) =
      rectanglePoint (Geometry.target e) v) : certifiedLegData.map e u = (v : Plane) :=
  rectanglePoint_injective_large (Geometry.target e)
    (legWindows_map_abs_le e u) (square_abs_le_large v) h

theorem certified_chart_relation_eq_physical :
    ChartSymbolicSystem.relation certifiedLegData = FullSectionFactor.relation certifiedLegData := by
  apply Set.Subset.antisymm (ChartSymbolicSystem.relation_subset_physical certifiedLegData)
  rintro ⟨x, y⟩ ⟨e, hs, ht, hf⟩
  refine ⟨e, hs, ht, ?_⟩
  apply certified_map_eq_of_project
  have hfirst : IsFirstReturn sectionPlane (FullSectionFactor.point x)
      (certifiedLegData.time e x.2) := by
    simpa only [FullSectionFactor.point, hs] using certifiedLegData.firstReturn e x.2
  have htime := (FullSectionFactor.roof_firstReturn certifiedLegData x).time_unique hfirst
  change torusFlow (FullSectionFactor.roof certifiedLegData x) (rectanglePoint x.1 x.2) =
    rectanglePoint y.1 y.2 at hf
  rw [htime, ← hs, certifiedLegData.map_eq_flow] at hf
  simpa only [ht] using hf

theorem certified_chart_invariantSet_eq_physical :
    ChartSymbolicSystem.invariantSet certifiedLegData = FullSectionFactor.invariantSet certifiedLegData := by
  ext q
  constructor
  · rintro ⟨x, rfl⟩
    refine ⟨⟨x.val, ?_⟩, rfl⟩
    intro n
    rw [← certified_chart_relation_eq_physical]
    exact x.property n
  · rintro ⟨x, rfl⟩
    refine ⟨⟨x.val, ?_⟩, rfl⟩
    intro n
    rw [certified_chart_relation_eq_physical]
    exact x.property n

noncomputable def fullToChart : FullSectionFactor.invariantSet certifiedLegData ≃ₜ
    ChartSymbolicSystem.invariantSet certifiedLegData :=
  Homeomorph.setCongr certified_chart_invariantSet_eq_physical.symm

theorem fullToChart_return (x : FullSectionFactor.invariantSet certifiedLegData) :
    fullToChart (FullSectionFactor.returnMap certifiedLegData x) =
      ChartSymbolicSystem.returnMap certifiedLegData (fullToChart x) := by
  apply Subtype.ext
  change (FullSectionFactor.returnMap certifiedLegData x : Torus) =
    (ChartSymbolicSystem.returnMap certifiedLegData (fullToChart x) : Torus)
  rw [← FullSectionFactor.returnMap_eq_flow, ← ChartSymbolicSystem.returnMap_eq_flow]
  have ht := (FullSectionFactor.return_firstReturn certifiedLegData x).time_unique
    (ChartSymbolicSystem.return_firstReturn certifiedLegData (fullToChart x))
  rw [ht]
  rfl

noncomputable def certifiedPhysicalGraphConjugacy (h : CertifiedConeDerivativeBounds) :
    FullSectionFactor.invariantSet certifiedLegData ≃ₜ ChartSymbolicSystem.admissible :=
  fullToChart.trans (certifiedGraphConjugacy h)

theorem certifiedPhysicalGraphConjugacy_semiconj (h : CertifiedConeDerivativeBounds) :
    Function.Semiconj (certifiedPhysicalGraphConjugacy h)
      (FullSectionFactor.returnMap certifiedLegData) ChartSymbolicSystem.symbolicShift := by
  intro x
  change certifiedGraphConjugacy h (fullToChart (FullSectionFactor.returnMap certifiedLegData x)) =
    ChartSymbolicSystem.symbolicShift (certifiedGraphConjugacy h (fullToChart x))
  rw [fullToChart_return]
  exact certifiedGraphConjugacy_semiconj h _

namespace PhysicalReturnCocycle
open CertifiedHyperbolicCocycle

theorem full_invariantSet_has_phase (q : FullSectionFactor.invariantSet certifiedLegData) :
    ∃ x : Base, torusPhase x = q := by
  have hq : q.val ∈ ChartSymbolicSystem.invariantSet certifiedLegData :=
    Eq.mpr (congrArg (fun S : Set Torus => q.val ∈ S) certified_chart_invariantSet_eq_physical) q.property
  exact hq

theorem segmentTube_eq_fullSectionTube : segmentTube = FullSectionFactor.flowTube certifiedLegData := by
  apply Set.Subset.antisymm segmentTube_subset_fullSectionTube
  intro q hq
  obtain ⟨y, t, ht, rfl⟩ := (FullSectionFactor.mem_flowTube_iff certifiedLegData q).mp hq
  obtain ⟨x, hx⟩ := full_invariantSet_has_phase y
  have hfirst := time_firstReturn x
  rw [hx] at hfirst
  have htime := hfirst.time_unique (FullSectionFactor.return_firstReturn certifiedLegData y)
  rw [← hx]
  apply segmentPoint_mem_tube x
  rwa [htime]

/-- The conditional bundles are defined on exactly the full physical flow
tube in the manuscript, not merely on a chart-selected subset of it. -/
theorem conditional_full_tube_hyperbolicity (h : CertifiedConeDerivativeBounds) :
    segmentTube = FullSectionFactor.flowTube certifiedLegData ∧
    segmentTube.Nonempty ∧ IsCompact segmentTube ∧
    (∀ t : ℝ, torusFlow t '' segmentTube = segmentTube) ∧
    (∀ q : segmentTube, torusField q ≠ 0) ∧ Nonempty HyperbolicTubeData :=
  ⟨segmentTube_eq_fullSectionTube, conditional_physical_hyperbolicity h⟩

end PhysicalReturnCocycle
end ABCFlow

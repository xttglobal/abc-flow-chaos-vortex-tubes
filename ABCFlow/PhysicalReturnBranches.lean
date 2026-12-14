/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ReturnBranchSpaces

/-!
The compact branch coordinates carry actual physical first returns to N0.
The short branch uses one section leg. The long branch sums all eight
physical durations and excludes N0 at every intermediate section hit.
-/

set_option autoImplicit false

namespace ABCFlow.SectionLegData

open Set

noncomputable def shortSource (L : SectionLegData) (p : L.Short) : Torus :=
  rectanglePoint 0 p.val.1

noncomputable def shortTime (L : SectionLegData) (p : L.Short) : ℝ := L.time 0 p.val.1

theorem shortSource_continuous (L : SectionLegData) : Continuous L.shortSource :=
  (rectanglePoint_continuous 0).comp
    (continuous_subtype_val.comp (continuous_fst.comp continuous_subtype_val))

theorem shortTime_continuous (L : SectionLegData) : Continuous L.shortTime :=
  (L.continuous_time 0).comp (continuous_fst.comp continuous_subtype_val)

theorem shortSource_injective (L : SectionLegData) : Function.Injective L.shortSource := by
  intro p q h
  apply L.short_initial_injective
  exact Subtype.ext (rectanglePoint_injOn 0 p.val.1.property q.val.1.property h)

theorem short_flow_eq (L : SectionLegData) (p : L.Short) :
    torusFlow (L.shortTime p) (L.shortSource p) = rectanglePoint 0 p.val.2 := by
  simpa only [shortSource, shortTime, show Geometry.source 0 = 0 from rfl,
    show Geometry.target 0 = 0 from rfl, p.property] using L.map_eq_flow 0 p.val.1

theorem short_return (L : SectionLegData) (p : L.Short) :
    IsFirstReturn N0 (L.shortSource p) (L.shortTime p) ∧
      L.shortTime p ∈ Icc (Geometry.lowerTime 0) EntropyConstants.selfTime := by
  apply LoopReturn.self_return_with_bounds _ _ (L.firstReturn 0 p.val.1) _ (L.time_bounds 0 p.val.1)
  change torusFlow (L.shortTime p) (L.shortSource p) ∈ N0
  rw [L.short_flow_eq]
  exact rectanglePoint_mem 0 p.val.2.property

noncomputable def shortParameters (L : SectionLegData) : ReturnParameters L.Short where
  source := L.shortSource
  continuous_source := L.shortSource_continuous
  injective_source := L.shortSource_injective
  source_mem p := rectanglePoint_mem 0 p.val.1.property
  time := L.shortTime
  continuous_time := L.shortTime_continuous
  firstReturn p := (L.short_return p).1

noncomputable def longPoint {L : SectionLegData} (p : L.Long) (i : ℕ) : Torus :=
  rectanglePoint (vertex i) (longCoordinate p i)

noncomputable def longLegTime (L : SectionLegData) (p : L.Long) (i : ℕ) : ℝ :=
  if hi : i < 8 then L.time ⟨i + 1, by omega⟩ (longCoordinate p i) else 0

noncomputable def longTime (L : SectionLegData) (p : L.Long) : ℝ :=
  ∑ i ∈ Finset.range 8, L.longLegTime p i

theorem longPoint_continuous (L : SectionLegData) (i : ℕ) :
    Continuous (fun p : L.Long => longPoint p i) :=
  (rectanglePoint_continuous (vertex i)).comp
    (continuous_subtype_val.comp (L.longCoordinate_continuous i))

theorem longLegTime_continuous (L : SectionLegData) (i : ℕ) :
    Continuous (fun p : L.Long => L.longLegTime p i) := by
  by_cases hi : i < 8
  · simpa only [longLegTime, dif_pos hi, Function.comp_def] using!
      (L.continuous_time ⟨i + 1, by omega⟩).comp (L.longCoordinate_continuous i)
  · simpa only [longLegTime, dif_neg hi] using (continuous_const : Continuous (fun _ : L.Long => (0 : ℝ)))

theorem longTime_continuous (L : SectionLegData) : Continuous L.longTime :=
  FirstReturnChain.totalTime_continuous 8 (fun i p => L.longLegTime p i)
    (fun i _ => L.longLegTime_continuous i)

theorem long_sectionReturn (L : SectionLegData) (p : L.Long) (i : ℕ) (hi : i < 8) :
    IsFirstReturn sectionPlane (longPoint p i) (L.longLegTime p i) := by
  simpa only [longPoint, longLegTime, dif_pos hi, source_long i hi] using!
    L.firstReturn ⟨i + 1, by omega⟩ (longCoordinate p i)

theorem long_next (L : SectionLegData) (p : L.Long) (i : ℕ) (hi : i < 8) :
    torusFlow (L.longLegTime p i) (longPoint p i) = longPoint p (i + 1) := by
  simpa only [longPoint, longLegTime, dif_pos hi, source_long i hi, target_long i hi,
    long_link p i hi] using! L.map_eq_flow ⟨i + 1, by omega⟩ (longCoordinate p i)

theorem longPoint_mem (L : SectionLegData) (p : L.Long) (i : ℕ) (hi : i < 8) :
    longPoint p i ∈ (Geometry.rectangles ⟨i, hi⟩).carrier := by
  rw [longPoint, vertex_eq i hi]
  exact rectanglePoint_mem _ (longCoordinate p i).property

theorem long_leg_bounds (L : SectionLegData) (p : L.Long) (i : ℕ) (hi : i < 8) :
    L.longLegTime p i ∈ Icc (LoopReturn.longLower i) (LoopReturn.longUpper i) := by
  simpa only [longLegTime, LoopReturn.longLower, LoopReturn.longUpper, dif_pos hi] using!
    L.time_bounds ⟨i + 1, by omega⟩ (longCoordinate p i)

theorem long_return (L : SectionLegData) (p : L.Long) :
    IsFirstReturn N0 (longPoint p 0) (L.longTime p) ∧
      torusFlow (L.longTime p) (longPoint p 0) = longPoint p 8 ∧
      L.longTime p ∈ Icc LoopReturn.longLowerTime EntropyConstants.longTime := by
  apply LoopReturn.long_return_with_bounds (longPoint p) (L.longLegTime p)
    (L.long_sectionReturn p) (L.long_next p) (L.longPoint_mem p) _ (L.long_leg_bounds p)
  exact rectanglePoint_mem 0 (longCoordinate p 8).property

theorem longSource_injective (L : SectionLegData) :
    Function.Injective (fun p : L.Long => longPoint p 0) := by
  intro p q h
  apply L.long_initial_injective
  exact Subtype.ext (rectanglePoint_injOn 0 (longCoordinate p 0).property (longCoordinate q 0).property h)

noncomputable def longParameters (L : SectionLegData) : ReturnParameters L.Long where
  source p := longPoint p 0
  continuous_source := L.longPoint_continuous 0
  injective_source := L.longSource_injective
  source_mem p := rectanglePoint_mem 0 (longCoordinate p 0).property
  time := L.longTime
  continuous_time := L.longTime_continuous
  firstReturn p := (L.long_return p).1

/-- The branches are disjoint because their first section hits lie in
N0 and M-3 respectively. First-return uniqueness rules out a common source. -/
theorem branch_sources_disjoint (L : SectionLegData) (p : L.Short) (q : L.Long) :
    L.shortSource p ≠ longPoint q 0 := by
  intro hsource
  have hs : IsFirstReturn sectionPlane (L.shortSource p) (L.shortTime p) := L.firstReturn 0 p.val.1
  rw [hsource] at hs
  have htime := hs.time_unique (L.long_sectionReturn q 0 (by norm_num))
  have hpoint : rectanglePoint 0 p.val.2 = longPoint q 1 := by
    rw [← L.short_flow_eq p, hsource, htime]
    exact L.long_next q 0 (by norm_num)
  have hn : longPoint q 1 ∈ N0 := hpoint ▸ rectanglePoint_mem 0 p.val.2.property
  exact LoopReturn.intermediate_not_N0 (by decide : (1 : Fin 8) ≠ 0)
    (L.longPoint_mem q 1 (by norm_num)) hn

end ABCFlow.SectionLegData

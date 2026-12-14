/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PhysicalReturnBranches

/-!
The nine actual section-leg data construct the compact physical N0 return
branches and the original full two-symbol horseshoe. The numerical leg
data are still required; this module supplies no unconditional witness.
-/

set_option autoImplicit false

namespace ABCFlow.SectionLegData

open Set

noncomputable def parameters (L : SectionLegData) : ReturnParameters (L.Short ⊕ L.Long) :=
  L.shortParameters.sum L.longParameters L.branch_sources_disjoint

noncomputable def returnData (L : SectionLegData) : CompactReturnData := L.parameters.data

noncomputable def branchLabel (L : SectionLegData) : L.returnData.domain → Fin 2 :=
  L.parameters.label ReturnParameters.branchLabel

theorem branchLabel_continuous (L : SectionLegData) : Continuous L.branchLabel :=
  L.parameters.label_continuous ReturnParameters.branchLabel_continuous

theorem self_coordinateRelation (L : SectionLegData) {u v : Plane}
    (hu : u ∈ HSet.square) (hv : v ∈ HSet.square) (h : L.map 0 u = v) :
    L.returnData.coordinateRelation L.branchLabel 0 u v := by
  let p : L.Short := L.shortOf hu hv h
  exact L.parameters.coordinateRelation_of_parameter ReturnParameters.branchLabel (Sum.inl p)
    hu hv rfl (L.short_flow_eq p)

theorem long_coordinateRelation (L : SectionLegData) (p : ℕ → Plane)
    (hmem : ∀ i ≤ 8, p i ∈ HSet.square)
    (hlink : ∀ i (hi : i < 8), L.map ⟨i + 1, by omega⟩ (p i) = p (i + 1)) :
    L.returnData.coordinateRelation L.branchLabel 1 (p 0) (p 8) := by
  let q : L.Long := L.longOf p hmem hlink
  have hs : L.parameters.source (Sum.inr q) = rectanglePoint 0 (p 0) := by
    change rectanglePoint 0 (longCoordinate q 0) = _
    rw [L.longOf_coordinate p hmem hlink 0 (by norm_num)]
  have ht : torusFlow (L.parameters.time (Sum.inr q)) (L.parameters.source (Sum.inr q)) =
      rectanglePoint 0 (p 8) := by
    change torusFlow (L.longTime q) (longPoint q 0) = _
    rw [(L.long_return q).2.1]
    change rectanglePoint 0 (longCoordinate q 8) = _
    rw [L.longOf_coordinate p hmem hlink 8 (by norm_num)]
  exact L.parameters.coordinateRelation_of_parameter ReturnParameters.branchLabel (Sum.inr q)
    (hmem 0 (by norm_num)) (hmem 8 le_rfl) hs ht

theorem finiteRealization (L : SectionLegData) : L.returnData.FiniteRealization L.branchLabel :=
  LoopCovering.finiteRealization_of_nine_covers L.returnData L.branchLabel L.branchLabel_continuous
    L.map L.covers (fun _ hu _ hv h => L.self_coordinateRelation hu hv h)
    (fun p hmem hlink => L.long_coordinateRelation p hmem hlink)

/-- This constructs every field of the original target from the nine actual
section-return/crossing inputs. Compact branch data are constructed here. -/
noncomputable def horseshoe (L : SectionLegData) : ReturnHorseshoe :=
  L.returnData.horseshoe L.branchLabel L.branchLabel_continuous L.finiteRealization

theorem fullShiftClaim (L : SectionLegData) : FullShiftClaim := ⟨L.horseshoe⟩

noncomputable def roofLower (b : Fin 2) : ℝ :=
  if b = 0 then Geometry.lowerTime 0 else LoopReturn.longLowerTime

noncomputable def roofUpper (b : Fin 2) : ℝ :=
  if b = 0 then EntropyConstants.selfTime else EntropyConstants.longTime

theorem parameters_time_bounds (L : SectionLegData) (p : L.Short ⊕ L.Long) :
    L.parameters.time p ∈ Icc (roofLower (ReturnParameters.branchLabel p))
      (roofUpper (ReturnParameters.branchLabel p)) := by
  cases p with
  | inl p => simpa [roofLower, roofUpper, ReturnParameters.branchLabel] using! (L.short_return p).2
  | inr p => simpa [roofLower, roofUpper, ReturnParameters.branchLabel] using! (L.long_return p).2.2

theorem returnData_time_bounds (L : SectionLegData) (x : L.returnData.domain) :
    L.returnData.time x ∈ Icc (roofLower (L.branchLabel x)) (roofUpper (L.branchLabel x)) :=
  L.parameters.data_time_bounds ReturnParameters.branchLabel roofLower roofUpper L.parameters_time_bounds x

/-- The actual horseshoe roof has the original symbol-dependent physical
upper bounds, ready for the required flow-entropy comparison. -/
theorem horseshoe_time_upper (L : SectionLegData) (x : L.horseshoe.invariantSet) :
    L.horseshoe.returnTime x ≤ roofUpper (L.horseshoe.code x 0) :=
  L.returnData.returnTime_le_of_label_bound L.branchLabel roofUpper
    (fun y => (L.returnData_time_bounds y).2) x

end ABCFlow.SectionLegData

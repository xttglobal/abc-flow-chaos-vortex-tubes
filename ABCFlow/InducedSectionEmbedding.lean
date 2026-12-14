/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.IndexedBlockOrbit
import ABCFlow.FullSectionTube

/-! Expand every original N0 induced-return orbit into its one- or eight-leg
physical section paths. This proves inclusion in the paper's full section
set, and transfers the stronger physical entropy to its exact flow tube. -/
set_option autoImplicit false
namespace ABCFlow.SectionLegData
open Set

noncomputable def branchLength (L : SectionLegData) (p : L.Short ⊕ L.Long) : ℕ :=
  match p with
  | .inl _ => 1
  | .inr _ => 8

theorem branchLength_pos (L : SectionLegData) (p : L.Short ⊕ L.Long) :
    0 < L.branchLength p := by cases p <;> norm_num [branchLength]

noncomputable def branchPoint (L : SectionLegData) (p : L.Short ⊕ L.Long) (i : ℕ) : Torus :=
  match p with
  | .inl p => if i = 0 then L.shortSource p else rectanglePoint 0 p.val.2
  | .inr p => longPoint p i

theorem branchPoint_zero (L : SectionLegData) (p : L.Short ⊕ L.Long) :
    L.branchPoint p 0 = L.parameters.source p := by
  cases p <;> rfl

theorem branchPoint_end (L : SectionLegData) (p : L.Short ⊕ L.Long) :
    L.branchPoint p (L.branchLength p) =
      L.returnData.returnPoint (L.parameters.sourceHomeomorph p) := by
  change L.branchPoint p (L.branchLength p) =
    L.parameters.data.returnPoint (L.parameters.sourceHomeomorph p)
  rw [ReturnParameters.data_returnPoint]
  cases p with
  | inl p => exact (L.short_flow_eq p).symm
  | inr p => exact (L.long_return p).2.1.symm

def physicalSectionRelation (x y : Torus) : Prop :=
  ∃ e : Fin 9, x ∈ (Geometry.rectangles (Geometry.source e)).carrier ∧
    y ∈ (Geometry.rectangles (Geometry.target e)).carrier ∧
    ∃ t : ℝ, IsFirstReturn sectionPlane x t ∧ torusFlow t x = y

theorem branchPoint_link (L : SectionLegData) (p : L.Short ⊕ L.Long)
    (i : ℕ) (hi : i < L.branchLength p) :
    physicalSectionRelation (L.branchPoint p i) (L.branchPoint p (i + 1)) := by
  cases p with
  | inl p =>
    have he : i = 0 := by simpa [branchLength] using hi
    subst i
    refine ⟨0, rectanglePoint_mem 0 p.val.1.property,
      rectanglePoint_mem 0 p.val.2.property, L.shortTime p, L.firstReturn 0 p.val.1, ?_⟩
    exact L.short_flow_eq p
  | inr p =>
    have hi8 : i < 8 := hi
    refine ⟨⟨i + 1, by omega⟩, ?_, ?_, L.longLegTime p i,
      L.long_sectionReturn p i hi8, L.long_next p i hi8⟩
    · rw [source_long i hi8]
      exact rectanglePoint_mem _ (longCoordinate p i).property
    · rw [target_long i hi8]
      exact rectanglePoint_mem _ (longCoordinate p (i + 1)).property

/-- Every two-sided induced N0 orbit expands to a two-sided orbit of actual
first returns to the full section, through its prescribed physical point. -/
theorem induced_orbit_has_full_physical_orbit (L : SectionLegData) (o : L.returnData.Orbit) :
    FullSectionFactor.HasFullPhysicalOrbit (L.returnData.zeroPoint o) := by
  let p : ℤ → L.Short ⊕ L.Long := fun k => L.parameters.sourceHomeomorph.symm (o.val k)
  have hs (k : ℤ) : L.parameters.source (p k) = (o.val k : Torus) :=
    L.parameters.source_symm (o.val k)
  have hend (k : ℤ) : L.branchPoint (p k) (L.branchLength (p k)) =
      L.branchPoint (p (k + 1)) 0 := by
    rw [L.branchPoint_end, L.branchPoint_zero, hs]
    have he : L.parameters.sourceHomeomorph (p k) = o.val k :=
      L.parameters.sourceHomeomorph.apply_symm_apply (o.val k)
    rw [he]
    exact o.property k
  obtain ⟨q, hq, hlink⟩ := IndexedBlockOrbit.exists_orbit
    (fun k => L.branchLength (p k)) (fun k => L.branchLength_pos (p k))
    physicalSectionRelation (fun k i => L.branchPoint (p k) i)
    (fun k i hi => L.branchPoint_link (p k) i hi) hend
  refine ⟨q, ?_, hlink⟩
  rw [hq, L.branchPoint_zero, hs]
  rfl

theorem induced_invariantSet_subset_full (L : SectionLegData) :
    L.horseshoe.invariantSet ⊆ FullSectionFactor.invariantSet L := by
  intro x hx
  change x ∈ L.returnData.invariantSet at hx
  obtain ⟨o, rfl⟩ := hx
  exact (FullSectionFactor.mem_invariantSet_iff L _).mpr
    (L.induced_orbit_has_full_physical_orbit o)

theorem induced_flowTube_subset_full (L : SectionLegData) :
    L.horseshoe.flowTube ⊆ FullSectionFactor.flowTube L := by
  rintro y ⟨⟨x, t⟩, rfl⟩
  exact FullSectionFactor.mem_flowTube_of_time L
    ⟨x.val, L.induced_invariantSet_subset_full x.property⟩ _

end ABCFlow.SectionLegData
namespace ABCFlow
open Set

/-- The stronger physical entropy holds on the exact full eight-rectangle
flow tube appearing in the manuscript, with its standard restricted map. -/
theorem fullSectionTube_entropy_gt_01313142 :
    (((1313142 : ℝ) / 100000000 : ℝ) : EReal) <
      Dynamics.coverEntropy
        ((FullSectionFactor.flowTube_mapsTo certifiedLegData 1).restrict
          (torusFlow 1) (FullSectionFactor.flowTube certifiedLegData)
            (FullSectionFactor.flowTube certifiedLegData)) univ := by
  let W := FixedWeightWords.family 1600000000 300000000
  have hW : 0 < W.card := by
    rw [FixedWeightWords.family_card]
    exact Nat.choose_pos (by norm_num)
  have hc : ∀ a ∈ W, ReturnHorseshoe.wordCost SectionLegData.roofUpper a ≤
      (58799697325 : ℝ) := by
    intro a ha
    rw [FixedWeightWords.family_cost SectionLegData.roofUpper ha]
    simpa [SectionLegData.roofUpper] using SharpBlockEntropy.block_cost_le
  have hr : (1313142 : ℝ) / 100000000 * 58799697325 < Real.log (W.card : ℝ) := by
    rw [FixedWeightWords.family_card]
    exact SharpBlockEntropy.log_card_lower
  exact certifiedReturnSystem.entropy_gt_restrict_of_block
    (FullSectionFactor.flowTube certifiedLegData)
    (certifiedLegData.induced_invariantSet_subset_full.trans
      (FullSectionFactor.subset_flowTube certifiedLegData))
    (FullSectionFactor.flowTube_mapsTo certifiedLegData 1)
    SectionLegData.roofUpper certifiedLegData.horseshoe_time_upper W hW (by norm_num) hc hr

end ABCFlow

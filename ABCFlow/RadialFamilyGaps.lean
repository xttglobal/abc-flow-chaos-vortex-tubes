/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CircleFamilyLabels
import ABCFlow.RadialMembership
import ABCFlow.MonotoneGapImages

/-! The exact geometric complement gaps of a compact ordered positive radial family. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.RadialGeometry.CompactRadialFamily
open Set Function CompactRealGaps
variable (F : CompactRadialFamily)

def evaluation (w : Circle) (a : F.labels) : ℝ := F.leaf a w
def geometricGap (g : Gap F.labels) : Set ℂ :=
  openGap (F.leaf (leftLabel g)) (F.leaf (rightLabel g))

theorem evaluation_continuous (w : Circle) : Continuous (F.evaluation w) :=
  (continuous_eval_const w).comp F.leaf_continuous

theorem evaluation_monotone (w : Circle) : Monotone (F.evaluation w) :=
  fun _ _ h => F.leaf_mono h w

theorem union_mem_iff (z : ℂ) :
    z ∈ familyUnion F.radii ↔ ∃ a : F.labels, ‖z‖ = F.leaf a (direction z) := by
  constructor
  · intro hz
    obtain ⟨ρ,hρ⟩ := mem_iUnion.mp hz
    obtain ⟨hρ,hz⟩ := mem_iUnion.mp hρ
    have hr : ρ ∈ range F.leaf := by rw [F.leaf_range]; exact hρ
    obtain ⟨a,rfl⟩ := hr
    exact ⟨a,(graph_mem_iff (F.positive _ (F.leaf_mem a)) z).mp hz⟩
  · rintro ⟨a,ha⟩
    exact mem_iUnion.mpr ⟨F.leaf a,mem_iUnion.mpr ⟨F.leaf_mem a,
      (graph_mem_iff (F.positive _ (F.leaf_mem a)) z).mpr ha⟩⟩

theorem geometric_gap_mem (g : Gap F.labels) (z : ℂ) :
    z ∈ F.geometricGap g ↔ ‖z‖ ∈ valueGap (F.evaluation (direction z)) g :=
  open_gap_mem_iff (F.positive _ (F.leaf_mem (leftLabel g)))
    (F.positive _ (F.leaf_mem (rightLabel g))) z

theorem geometric_gaps_pairwise : Pairwise (Disjoint on F.geometricGap) := by
  intro g h hne
  apply Set.disjoint_left.mpr
  intro z hz hg
  exact Set.disjoint_left.mp
    (value_gaps_pairwise (F.evaluation_monotone (direction z)) hne)
    ((F.geometric_gap_mem g z).mp hz) ((F.geometric_gap_mem h z).mp hg)

theorem union_disjoint_geometric_gaps :
    Disjoint (familyUnion F.radii) (⋃ g, F.geometricGap g) := by
  apply Set.disjoint_left.mpr
  intro z hz hg
  obtain ⟨g,hg⟩ := mem_iUnion.mp hg
  obtain ⟨a,ha⟩ := (F.union_mem_iff z).mp hz
  exact Set.disjoint_left.mp
    (value_gap_excludes_range (F.evaluation_monotone (direction z)) g)
    ((F.geometric_gap_mem g z).mp hg) ⟨a,ha.symm⟩

theorem union_subset_band {α β : F.labels}
    (hα : IsLeast F.labels α.val) (hβ : IsGreatest F.labels β.val) :
    familyUnion F.radii ⊆ closedBand (F.leaf α) (F.leaf β) := by
  intro z hz
  obtain ⟨a,ha⟩ := (F.union_mem_iff z).mp hz
  apply (closed_band_mem_iff (F.positive _ (F.leaf_mem α))
    (F.positive _ (F.leaf_mem β)) z).mpr
  rw [ha]
  exact ⟨F.leaf_mono (hα.2 a.property) _, F.leaf_mono (hβ.2 a.property) _⟩

theorem geometric_gap_subset_band {α β : F.labels}
    (hα : IsLeast F.labels α.val) (hβ : IsGreatest F.labels β.val) (g : Gap F.labels) :
    F.geometricGap g ⊆ closedBand (F.leaf α) (F.leaf β) := by
  intro z hz
  have hg := (F.geometric_gap_mem g z).mp hz
  apply (closed_band_mem_iff (F.positive _ (F.leaf_mem α))
    (F.positive _ (F.leaf_mem β)) z).mpr
  exact ⟨(F.leaf_mono (hα.2 (leftLabel g).property) _).trans hg.1.le,
    hg.2.le.trans (F.leaf_mono (hβ.2 (rightLabel g).property) _)⟩

theorem geometric_gap_partition {α β : F.labels}
    (hα : IsLeast F.labels α.val) (hβ : IsGreatest F.labels β.val) :
    closedBand (F.leaf α) (F.leaf β) =
      familyUnion F.radii ∪ ⋃ g, F.geometricGap g := by
  ext z
  constructor
  · intro hz
    by_cases hu : z ∈ familyUnion F.radii
    · exact Or.inl hu
    have hb := (closed_band_mem_iff (F.positive _ (F.leaf_mem α))
      (F.positive _ (F.leaf_mem β)) z).mp hz
    have hn : ‖z‖ ∉ range (F.evaluation (direction z)) := by
      rintro ⟨a,ha⟩
      exact hu ((F.union_mem_iff z).mpr ⟨a,ha.symm⟩)
    obtain ⟨g,hg⟩ := exists_value_gap_of_cuts F.labels_compact
      (F.evaluation_continuous (direction z)) (F.evaluation_monotone (direction z))
      hn ⟨α,hb.1⟩ ⟨β,hb.2⟩
    exact Or.inr (mem_iUnion.mpr ⟨g,(F.geometric_gap_mem g z).mpr hg⟩)
  · rintro (hu | hg)
    · exact F.union_subset_band hα hβ hu
    · obtain ⟨g,hg⟩ := mem_iUnion.mp hg
      exact F.geometric_gap_subset_band hα hβ g hg

end ABCFlow.RadialGeometry.CompactRadialFamily


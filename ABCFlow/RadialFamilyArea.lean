/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RadialFamilyGaps
import ABCFlow.CompactGapMeasure

/-! The whole compact ordered radial family's planar area equals its scalar-label measure. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.RadialGeometry.CompactRadialFamily
open Set MeasureTheory CompactRealGaps
open scoped ENNReal
variable (F : CompactRadialFamily)

theorem geometric_gap_volume (g : Gap F.labels) :
    volume (F.geometricGap g) = ENNReal.ofReal (g.val.2 - g.val.1) := by
  change volume (openGap (F.leaf (leftLabel g)) (F.leaf (rightLabel g))) = _
  rw [open_gap_volume (F.leaf (leftLabel g)).continuous
    (F.leaf (rightLabel g)).continuous
    (F.positive _ (F.leaf_mem (leftLabel g)))
    (F.positive _ (F.leaf_mem (rightLabel g))) (F.leaf_mono g.property.2.2.1.le),
    ← circle_area_eq, ← circle_area_eq, F.leaf_label, F.leaf_label]
  rfl

theorem band_volume_labels {α β : F.labels} (h : α.val ≤ β.val) :
    volume (closedBand (F.leaf α) (F.leaf β)) = ENNReal.ofReal (β.val - α.val) := by
  rw [closed_band_volume (F.leaf α).continuous (F.leaf β).continuous
    (F.positive _ (F.leaf_mem α)) (F.positive _ (F.leaf_mem β)) (F.leaf_mono h),
    ← circle_area_eq, ← circle_area_eq, F.leaf_label, F.leaf_label]

theorem family_union_volume : volume (familyUnion F.radii) = volume F.labels := by
  by_cases hn : F.radii.Nonempty
  · have hl : F.labels.Nonempty := by
      obtain ⟨ρ,hρ⟩ := hn
      exact ⟨circleArea ρ,⟨⟨ρ,hρ⟩,rfl⟩⟩
    obtain ⟨a,ha⟩ := F.labels_compact.exists_isLeast hl
    obtain ⟨b,hb⟩ := F.labels_compact.exists_isGreatest hl
    let α : F.labels := ⟨a,ha.1⟩
    let β : F.labels := ⟨b,hb.1⟩
    exact measure_eq_of_matching_gaps volume F.labels_compact ha hb
      (fun g => (open_gap_open (F.leaf (leftLabel g)).continuous
        (F.leaf (rightLabel g)).continuous
        (F.positive _ (F.leaf_mem (leftLabel g)))
        (F.positive _ (F.leaf_mem (rightLabel g)))).measurableSet)
      F.geometric_gaps_pairwise F.union_disjoint_geometric_gaps
      (F.geometric_gap_partition (α := α) (β := β) ha hb)
      (F.band_volume_labels (α := α) (β := β) (ha.2 hb.1)) F.geometric_gap_volume
  · have hr : F.radii = ∅ := Set.not_nonempty_iff_eq_empty.mp hn
    have hl : F.labels = ∅ := by
      ext x
      change (∃ ρ : F.radii, circleArea ρ.val = x) ↔ False
      exact ⟨fun ⟨ρ,_⟩ => hn ⟨ρ.val,ρ.property⟩,False.elim⟩
    simp [familyUnion,hr,hl]

end ABCFlow.RadialGeometry.CompactRadialFamily


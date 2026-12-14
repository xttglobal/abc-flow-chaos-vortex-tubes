/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ReturnClock

/-! The actual compact, fully flow-invariant tube over a return invariant set.
The definition uses bounded physical return segments, not their closure or an
arbitrary ambient invariant enlargement.
-/
set_option autoImplicit false
namespace ABCFlow.ReturnHorseshoe
open Set

noncomputable def flowTube (S : ReturnHorseshoe) : Set Torus :=
  Set.range (fun p : S.invariantSet × Icc (0 : ℝ) 1 =>
    torusFlow (p.2.val * S.returnTime p.1) p.1)

theorem flowTube_compact (S : ReturnHorseshoe) : IsCompact S.flowTube := by
  letI : CompactSpace S.invariantSet := isCompact_iff_compactSpace.mp S.compact
  letI : CompactSpace (Icc (0 : ℝ) 1) := isCompact_iff_compactSpace.mp isCompact_Icc
  apply isCompact_range
  exact torusFlow.cont'.comp
    (((continuous_subtype_val.comp continuous_snd).mul
      (S.continuous_returnTime.comp continuous_fst)).prodMk
      (continuous_subtype_val.comp continuous_fst))

theorem mem_flowTube_of_segment (S : ReturnHorseshoe) (x : S.invariantSet)
    {t : ℝ} (ht : t ∈ Icc 0 (S.returnTime x)) : torusFlow t x ∈ S.flowTube := by
  have hpos := (S.firstReturn x).1
  refine ⟨(x, ⟨t / S.returnTime x,
    ⟨div_nonneg ht.1 hpos.le, (div_le_one hpos).mpr ht.2⟩⟩), ?_⟩
  change torusFlow ((t / S.returnTime x) * S.returnTime x) x = torusFlow t x
  rw [div_mul_cancel₀ _ (ne_of_gt hpos)]

theorem subset_flowTube (S : ReturnHorseshoe) : S.invariantSet ⊆ S.flowTube := by
  intro x hx
  simpa using S.mem_flowTube_of_segment ⟨x, hx⟩
    (show (0 : ℝ) ∈ Icc 0 (S.returnTime ⟨x, hx⟩) from
      ⟨le_rfl, (S.firstReturn ⟨x, hx⟩).1.le⟩)

theorem mem_flowTube_of_nonneg_time (S : ReturnHorseshoe) (x : S.invariantSet)
    {t : ℝ} (ht : 0 ≤ t) : torusFlow t x ∈ S.flowTube := by
  obtain ⟨n, hn, hn'⟩ := S.exists_returnClock_interval x ht
  rw [S.flow_returnClock_phase x n t]
  apply S.mem_flowTube_of_segment
  rw [S.returnClock_succ] at hn'
  constructor <;> linarith

theorem mem_flowTube_of_time (S : ReturnHorseshoe) (x : S.invariantSet)
    (t : ℝ) : torusFlow t x ∈ S.flowTube := by
  obtain ⟨r, R, hr, hbound⟩ := S.returnTime_uniform_bounds
  obtain ⟨N, hN⟩ := exists_nat_gt (-t / r)
  obtain ⟨y, hy⟩ := S.returnMap.surjective.iterate N x
  have hlarge := (div_lt_iff₀ hr).mp hN
  have hclock := S.returnClock_lower (fun z => (hbound z).1) y N
  have ht : 0 ≤ t + S.returnClock y N := by linarith
  have h := S.mem_flowTube_of_nonneg_time y ht
  rw [Flow.map_add, S.returnClock_flow, hy] at h
  exact h

theorem flowTube_mapsTo (S : ReturnHorseshoe) (t : ℝ) :
    MapsTo (torusFlow t) S.flowTube S.flowTube := by
  rintro y ⟨⟨x, s⟩, rfl⟩
  rw [← Flow.map_add]
  exact S.mem_flowTube_of_time x _

theorem flowTube_image_eq (S : ReturnHorseshoe) (t : ℝ) :
    torusFlow t '' S.flowTube = S.flowTube := by
  refine Set.Subset.antisymm ?_ ?_
  · exact Set.image_subset_iff.mpr (S.flowTube_mapsTo t)
  intro x hx
  refine ⟨torusFlow (-t) x, S.flowTube_mapsTo (-t) hx, ?_⟩
  rw [← Flow.map_add, add_neg_cancel]
  simp

theorem mem_flowTube_iff (S : ReturnHorseshoe) (y : Torus) :
    y ∈ S.flowTube ↔ ∃ x : S.invariantSet, ∃ t ∈ Icc 0 (S.returnTime x),
      torusFlow t x = y := by
  constructor
  · rintro ⟨⟨x, s⟩, rfl⟩
    refine ⟨x, s.val * S.returnTime x, ?_, rfl⟩
    constructor
    · exact mul_nonneg s.property.1 (S.firstReturn x).1.le
    · simpa using mul_le_mul_of_nonneg_right s.property.2 (S.firstReturn x).1.le
  · rintro ⟨x, t, ht, rfl⟩
    exact S.mem_flowTube_of_segment x ht

end ABCFlow.ReturnHorseshoe


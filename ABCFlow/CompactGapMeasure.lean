/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CompactRealGaps
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-! Exact countable gap measure and finite cancellation for matching partitions. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.CompactRealGaps
open Set Function MeasureTheory
open scoped ENNReal

def gapSum (S : Set ℝ) : ℝ≥0∞ :=
  ∑' g : Gap S, ENNReal.ofReal (g.val.2 - g.val.1)

theorem gap_union_volume (S : Set ℝ) :
    volume (⋃ g : Gap S, gapInterval g) = gapSum S := by
  letI := gap_countable S
  rw [measure_iUnion (gap_intervals_pairwise S) (fun _ => measurableSet_Ioo)]
  simp only [gapInterval, Real.volume_Ioo, gapSum]

theorem volume_add_gaps {S : Set ℝ} (hS : IsCompact S)
    {α β : ℝ} (hα : IsLeast S α) (hβ : IsGreatest S β) :
    volume S + gapSum S = ENNReal.ofReal (β - α) := by
  letI := gap_countable S
  calc
    volume S + gapSum S = volume (S ∪ ⋃ g : Gap S, gapInterval g) := by
      rw [measure_union (disjoint_gap_union S)
        (MeasurableSet.iUnion (fun _ => measurableSet_Ioo)), gap_union_volume]
    _ = volume (Icc α β) := congrArg volume (bounded_gap_partition hS hα hβ).symm
    _ = _ := Real.volume_Icc

theorem gap_sum_ne_top {S : Set ℝ} (hS : IsCompact S) (hne : S.Nonempty) :
    gapSum S ≠ ∞ := by
  have he := volume_add_gaps hS (hS.isLeast_sInf hne) (hS.isGreatest_sSup hne)
  have hl : gapSum S ≤ ENNReal.ofReal (sSup S - sInf S) := by
    rw [← he]
    exact le_add_left le_rfl
  exact ne_top_of_le_ne_top ENNReal.ofReal_ne_top hl

theorem measure_eq_of_matching_gaps {X : Type*} [MeasurableSpace X] (μ : Measure X)
    {S : Set ℝ} (hS : IsCompact S) {α β : ℝ}
    (hα : IsLeast S α) (hβ : IsGreatest S β)
    {U B : Set X} {G : Gap S → Set X}
    (hG : ∀ g, MeasurableSet (G g)) (hd : Pairwise (Disjoint on G))
    (hU : Disjoint U (⋃ g, G g)) (hpartition : B = U ∪ ⋃ g, G g)
    (hB : μ B = ENNReal.ofReal (β - α))
    (hvol : ∀ g, μ (G g) = ENNReal.ofReal (g.val.2 - g.val.1)) :
    μ U = volume S := by
  letI := gap_countable S
  have hg : μ (⋃ g, G g) = gapSum S := by
    rw [measure_iUnion hd hG]
    exact tsum_congr hvol
  have he : μ U + gapSum S = ENNReal.ofReal (β - α) := by
    rw [← hg, ← measure_union hU (MeasurableSet.iUnion hG), ← hpartition, hB]
  apply (ENNReal.add_left_inj (gap_sum_ne_top hS ⟨α, hα.1⟩)).mp
  exact he.trans (volume_add_gaps hS hα hβ).symm

end ABCFlow.CompactRealGaps


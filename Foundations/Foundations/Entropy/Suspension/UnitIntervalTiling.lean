/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Suspension.UnitSlabCoordinates
import Mathlib.MeasureTheory.Integral.Lebesgue.Add

/-! Literal disjoint unit-interval tiling of the nonnegative real half-line. -/
noncomputable section
open MeasureTheory Set
open scoped ENNReal
namespace Foundations.Entropy.UnitSlab

def unitInterval (j : ℕ) : Set ℝ := Ico (j : ℝ) ((j : ℝ)+1)

theorem unitInterval_disjoint : Pairwise (fun i j => Disjoint (unitInterval i) (unitInterval j)) := by
  intro i j hij
  apply Set.disjoint_left.mpr
  intro s hs ht
  rcases lt_or_gt_of_ne hij with h | h
  · have hn : i+1 ≤ j := h
    have hr : (i : ℝ)+1 ≤ j := by exact_mod_cast hn
    have hi : s < (i : ℝ)+1 := hs.2
    have hj : (j : ℝ) ≤ s := ht.1
    linarith
  · have hn : j+1 ≤ i := h
    have hr : (j : ℝ)+1 ≤ i := by exact_mod_cast hn
    have hi : (i : ℝ) ≤ s := hs.1
    have hj : s < (j : ℝ)+1 := ht.2
    linarith

theorem iUnion_unitInterval : (⋃ j : ℕ, unitInterval j) = Ici (0 : ℝ) := by
  ext s
  simp only [mem_iUnion,mem_Ici]
  constructor
  · rintro ⟨j,hj⟩
    exact (Nat.cast_nonneg j).trans hj.1
  · intro hs
    exact ⟨⌊s⌋₊,Nat.floor_le hs,Nat.lt_floor_add_one s⟩

theorem lintegral_unitInterval (j : ℕ) (f : ℝ → ℝ≥0∞) (hf : Measurable f) :
    (∫⁻ u in Ico (0 : ℝ) 1, f (u+(j : ℝ))) = ∫⁻ s in unitInterval j, f s := by
  have hp : (fun u : ℝ => u+(j : ℝ)) ⁻¹' unitInterval j = Ico (0 : ℝ) 1 := by
    ext u
    simp only [mem_preimage,unitInterval,mem_Ico]
    constructor <;> rintro ⟨h1,h2⟩ <;> constructor <;> linarith
  have hm := (measurePreserving_add_right (volume : Measure ℝ) (j : ℝ)).setLIntegral_comp_preimage
    (s := unitInterval j) measurableSet_Ico hf
  rw [hp] at hm
  exact hm

/-- Tonelli and the exact half-open tiling, with infinite values allowed. -/
theorem lintegral_unit_tiling (f : ℝ → ℝ≥0∞) (hf : Measurable f) :
    (∫⁻ u in Ico (0 : ℝ) 1, ∑' j : ℕ, f (u+(j : ℝ))) = ∫⁻ s in Ici (0 : ℝ), f s := by
  have ht := lintegral_tsum (μ := volume.restrict (Ico (0 : ℝ) 1))
    (f := fun (j : ℕ) (u : ℝ) => f (u+(j : ℝ)))
    (fun j => (hf.comp (measurable_id.add_const (j : ℝ))).aemeasurable)
  rw [ht]
  simp_rw [lintegral_unitInterval _ f hf]
  have hu := lintegral_iUnion (μ := (volume : Measure ℝ)) (s := unitInterval)
    (fun _ => measurableSet_Ico) unitInterval_disjoint f
  rw [iUnion_unitInterval] at hu
  exact hu.symm

/-- Truncation at the actual real roof is exact, without an upper-bound premise. -/
theorem lintegral_unit_columns (t : ℝ) (f : ℝ → ℝ≥0∞) (hf : Measurable f) :
    (∫⁻ u in Ico (0 : ℝ) 1, ∑' j : ℕ, if u+(j : ℝ) < t then f (u+(j : ℝ)) else 0) =
      ∫⁻ s in Ico (0 : ℝ) t, f s := by
  have ht := lintegral_unit_tiling ((Iio t).indicator f) (hf.indicator measurableSet_Iio)
  have hs : Iio t ∩ Ici (0 : ℝ) = Ico 0 t := by ext s; simp only [mem_inter_iff,mem_Iio,mem_Ici,mem_Ico,and_comm]
  rw [lintegral_indicator measurableSet_Iio,Measure.restrict_restrict measurableSet_Iio,hs] at ht
  simpa only [Set.indicator_apply,mem_Iio] using ht

end Foundations.Entropy.UnitSlab

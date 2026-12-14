/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Suspension.UnitCircleMeasure
import Foundations.Entropy.Suspension.UnitIntervalTiling
import Foundations.Entropy.Suspension.IntegerTowerPreservation

/-! Transfer of the literal product-counting tower measure to the actual
product-Lebesgue real-roof strip. -/
noncomputable section
open MeasureTheory Set
open scoped ENNReal BigOperators
namespace Foundations.Entropy.UnitSlab
open RealRoofSlab IntegerRoofTower
variable {X : Type*} [MeasurableSpace X]

theorem measurable_strip (τ : X → ℝ) (hτ : Measurable τ) : MeasurableSet (strip τ) :=
  (measurableSet_le measurable_const measurable_snd).inter
    (measurableSet_lt measurable_snd (hτ.comp measurable_fst))

def height (τ : X → ℝ) (z : Tower τ) : X × ℝ := (toStrip τ z).val

theorem measurable_height (τ : X → ℝ) : Measurable (height τ) :=
  measurable_subtype_coe.comp (measurable_toStrip τ)

/-- The finite literal tower column equals its zero-padded series at every phase. -/
theorem columnSum_height (τ : X → ℝ) (hpos : ∀ x, 1 ≤ τ x)
    (f : X × ℝ → ℝ≥0∞) (z : X × Circle) :
    columnSum (roof τ) (roof_pos τ hpos) (f ∘ height τ) z =
      ∑' j : ℕ, if CircleGrid.phase 1 z.2+(j : ℝ) < τ z.1 then
        f (z.1,CircleGrid.phase 1 z.2+(j : ℝ)) else 0 := by
  unfold columnSum
  calc
    _ = ∑ j ∈ Finset.range (roof τ z), if CircleGrid.phase 1 z.2+(j : ℝ) < τ z.1 then
        f (z.1,CircleGrid.phase 1 z.2+(j : ℝ)) else 0 := by
      apply Finset.sum_congr rfl
      intro j hj
      have hj' := Finset.mem_range.mp hj
      have hh := (unitLevel_lt_returnCount (τ z.1) z.2 j).mp hj'
      simp only [point,dif_pos hj',Function.comp_apply,height,toStrip,if_pos hh]
    _ = _ := by
      symm
      apply tsum_eq_sum
      intro j hj
      have hj' : ¬ j < roof τ z := by simpa only [Finset.mem_range] using hj
      have hh : ¬ CircleGrid.phase 1 z.2+(j : ℝ) < τ z.1 :=
        fun h => hj' ((unitLevel_lt_returnCount _ _ _).mpr h)
      simp only [if_neg hh]

theorem measurable_heightSeries (t : ℝ) (f : ℝ → ℝ≥0∞) (hf : Measurable f) :
    Measurable (fun u : ℝ => ∑' j : ℕ, if u+(j : ℝ) < t then f (u+(j : ℝ)) else 0) := by
  apply Measurable.ennreal_tsum
  intro j
  exact Measurable.ite (measurableSet_lt (measurable_id.add_const (j : ℝ)) measurable_const)
    (hf.comp (measurable_id.add_const (j : ℝ))) measurable_const

/-- Exact raw measure integral identity; no upper roof bound or equal-mean premise. -/
theorem lintegral_height (μ : Measure X) [SFinite μ] (τ : X → ℝ) (hτ : Measurable τ)
    (hpos : ∀ x, 1 ≤ τ x) (f : X × ℝ → ℝ≥0∞) (hf : Measurable f) :
    (∫⁻ z, f (height τ z) ∂(towerMeasure (μ.prod (RotationSkewProduct.circleProbability 1)) (roof τ))) =
      ∫⁻ z in strip τ, f z ∂(μ.prod volume) := by
  letI := RotationSkewProduct.circleProbability_isProbability 1
  change (∫⁻ z, (f ∘ height τ) z ∂(towerMeasure
    (μ.prod (RotationSkewProduct.circleProbability 1)) (roof τ))) = _
  rw [lintegral_towerMeasure _ _ (measurable_roof τ hτ) (roof_pos τ hpos) _
    (hf.comp (measurable_height τ))]
  rw [lintegral_prod _ (measurable_columnSum _ (measurable_roof τ hτ) (roof_pos τ hpos)
    _ (hf.comp (measurable_height τ))).aemeasurable]
  rw [← lintegral_indicator (measurable_strip τ hτ),
    lintegral_prod _ (hf.indicator (measurable_strip τ hτ)).aemeasurable]
  apply lintegral_congr
  intro x
  have hx : Measurable (fun s : ℝ => f (x,s)) := hf.comp (measurable_const.prodMk measurable_id)
  have he : (fun u : Circle => columnSum (roof τ) (roof_pos τ hpos) (f ∘ height τ) (x,u)) =
      fun u => ∑' j : ℕ, if CircleGrid.phase 1 u+(j : ℝ) < τ x then
        f (x,CircleGrid.phase 1 u+(j : ℝ)) else 0 := by
    funext u
    exact columnSum_height τ hpos f (x,u)
  rw [he]
  rw [lintegral_unitPhase _ (measurable_heightSeries (τ x) _ hx),
    lintegral_unit_columns (τ x) _ hx]
  have hi : (fun s : ℝ => (strip τ).indicator f (x,s)) =
      (Ico (0 : ℝ) (τ x)).indicator (fun s => f (x,s)) := by
    funext s
    simp only [Set.indicator_apply,strip,mem_setOf_eq,mem_Ico]
  rw [hi,lintegral_indicator measurableSet_Ico]

/-- Literal product-Lebesgue measure on the half-open strip subtype. -/
def rawStripMeasure (μ : Measure X) (τ : X → ℝ) : Measure (Strip τ) :=
  (μ.prod volume).comap Subtype.val

theorem rawStripMeasure_map_coe (μ : Measure X) (τ : X → ℝ) (hτ : Measurable τ) :
    (rawStripMeasure μ τ).map Subtype.val = (μ.prod volume).restrict (strip τ) :=
  map_comap_subtype_coe (measurable_strip τ hτ) _

theorem height_preserving (μ : Measure X) [SFinite μ] (τ : X → ℝ) (hτ : Measurable τ)
    (hpos : ∀ x, 1 ≤ τ x) : MeasurePreserving (height τ)
      (towerMeasure (μ.prod (RotationSkewProduct.circleProbability 1)) (roof τ))
      ((μ.prod volume).restrict (strip τ)) := by
  refine ⟨measurable_height τ,?_⟩
  apply Measure.ext_of_lintegral
  intro f hf
  rw [lintegral_map hf (measurable_height τ)]
  exact lintegral_height μ τ hτ hpos f hf

/-- The literal coordinate equivalence transfers the raw measures exactly. -/
theorem coordinates_preserving_raw (μ : Measure X) [SFinite μ] (τ : X → ℝ)
    (hτ : Measurable τ) (hpos : ∀ x, 1 ≤ τ x) :
    MeasurePreserving (coordinates τ)
      (towerMeasure (μ.prod (RotationSkewProduct.circleProbability 1)) (roof τ))
      (rawStripMeasure μ τ) := by
  refine ⟨(coordinates τ).measurable,?_⟩
  apply (MeasurableEmbedding.subtype_coe (measurable_strip τ hτ)).map_injective
  rw [Measure.map_map measurable_subtype_coe (coordinates τ).measurable,
    rawStripMeasure_map_coe μ τ hτ]
  exact (height_preserving μ τ hτ hpos).map_eq

end Foundations.Entropy.UnitSlab

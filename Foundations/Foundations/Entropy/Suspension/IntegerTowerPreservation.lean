/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Suspension.IntegerTower
import Mathlib.MeasureTheory.Integral.Lebesgue.Countable

/-! Invariance of the literal positive integer-roof tower measure. -/
noncomputable section
open MeasureTheory Set
open scoped ENNReal BigOperators
namespace Foundations.Entropy.IntegerRoofTower
variable {X : Type*} [MeasurableSpace X]

/-- Total extension of the level inclusion, padding invalid levels by the base. -/
def point (r : X → ℕ) (hpos : ∀ x, 0 < r x) (z : X × ℕ) : Space r :=
  if h : z.2 < r z.1 then ⟨z,h⟩ else base r hpos z.1

omit [MeasurableSpace X] in
@[simp] theorem point_coe (r : X → ℕ) (hpos : ∀ x, 0 < r x) (z : Space r) :
    point r hpos z.val = z := by
  have hz : z.val.2 < r z.val.1 := z.property
  simp only [point,dif_pos hz]

omit [MeasurableSpace X] in
@[simp] theorem point_zero (r : X → ℕ) (hpos : ∀ x, 0 < r x) (x : X) :
    point r hpos (x,0) = base r hpos x := by
  simp only [point,dif_pos (hpos x),base]

theorem measurable_point (r : X → ℕ) (hr : Measurable r) (hpos : ∀ x, 0 < r x) :
    Measurable (point r hpos) := by
  apply Measurable.subtype_mk
  change Measurable (fun z => (point r hpos z).val)
  have he : (fun z => (point r hpos z).val) =
      fun z : X × ℕ => if z.2 < r z.1 then z else (z.1,0) := by
    funext z
    dsimp [point,base]
    split_ifs <;> rfl
  rw [he]
  exact Measurable.ite (measurable_domain r hr) measurable_id
    (measurable_fst.prodMk measurable_const)

def columnSum (r : X → ℕ) (hpos : ∀ x, 0 < r x) (f : Space r → ENNReal) (x : X) : ENNReal :=
  ∑ j ∈ Finset.range (r x), f (point r hpos (x,j))

/-- Tonelli and counting give the literal finite column sum. -/
theorem lintegral_towerMeasure (μ : Measure X) [SFinite μ] (r : X → ℕ) (hr : Measurable r)
    (hpos : ∀ x, 0 < r x) (f : Space r → ENNReal) (hf : Measurable f) :
    (∫⁻ z, f z ∂towerMeasure μ r) = ∫⁻ x, columnSum r hpos f x ∂μ := by
  have he := lintegral_subtype_comap (μ := μ.prod Measure.count) (measurable_domain r hr)
    (fun z => f (point r hpos z))
  simp only [point_coe] at he
  rw [towerMeasure,he,← lintegral_indicator (measurable_domain r hr)]
  change (∫⁻ z, (domain r).indicator (f ∘ point r hpos) z ∂μ.prod Measure.count) = _
  rw [lintegral_prod (μ := μ) (ν := Measure.count) _
    ((hf.comp (measurable_point r hr hpos)).indicator (measurable_domain r hr)).aemeasurable]
  apply lintegral_congr
  intro x
  have heq : (fun j : ℕ => (domain r).indicator (fun z => f (point r hpos z)) (x,j)) =
      (↑(Finset.range (r x)) : Set ℕ).indicator (fun j => f (point r hpos (x,j))) := by
    funext j
    simp only [Set.indicator_apply,domain,mem_setOf_eq,Finset.mem_coe,Finset.mem_range]
  change (∫⁻ j : ℕ, (domain r).indicator (fun z => f (point r hpos z)) (x,j) ∂Measure.count) = _
  rw [heq,lintegral_indicator (Finset.measurableSet _),lintegral_finset]
  simp only [Measure.count_singleton,mul_one,columnSum]

theorem measurable_columnSum (r : X → ℕ) (hr : Measurable r) (hpos : ∀ x, 0 < r x)
    (f : Space r → ENNReal) (hf : Measurable f) : Measurable (columnSum r hpos f) := by
  have hm := ((hf.comp (measurable_point r hr hpos)).indicator
    (measurable_domain r hr)).lintegral_prod_right' (ν := (Measure.count : Measure ℕ))
  have he : (fun x => ∫⁻ j : ℕ, (domain r).indicator (fun z => f (point r hpos z)) (x,j) ∂Measure.count) =
      columnSum r hpos f := by
    funext x
    have heq : (fun j : ℕ => (domain r).indicator (fun z => f (point r hpos z)) (x,j)) =
        (↑(Finset.range (r x)) : Set ℕ).indicator (fun j => f (point r hpos (x,j))) := by
      funext j
      simp only [Set.indicator_apply,domain,mem_setOf_eq,Finset.mem_coe,Finset.mem_range]
    rw [heq,lintegral_indicator (Finset.measurableSet _),lintegral_finset]
    simp only [Measure.count_singleton,mul_one,columnSum]
  exact he ▸ hm

theorem step_point (R : X ≃ᵐ X) (r : X → ℕ) (hpos : ∀ x, 0 < r x)
    (x : X) (j : ℕ) (hj : j+1 < r x) :
    step R r hpos (point r hpos (x,j)) = point r hpos (x,j+1) := by
  simp [point,show j < r x by omega,step,hj]

theorem step_point_top (R : X ≃ᵐ X) (r : X → ℕ) (hpos : ∀ x, 0 < r x) (x : X) :
    step R r hpos (point r hpos (x,r x-1)) = base r hpos (R x) := by
  have hp := hpos x
  simp [point,show r x-1 < r x by omega,step,show ¬ r x-1+1 < r x by omega]

/-- The only column-sum defect is the difference between the two base endpoints.
The additive identity remains meaningful at infinite values. -/
theorem columnSum_step (R : X ≃ᵐ X) (r : X → ℕ) (hpos : ∀ x, 0 < r x)
    (f : Space r → ENNReal) (x : X) :
    columnSum r hpos (f ∘ step R r hpos) x + f (base r hpos x) =
      columnSum r hpos f x + f (base r hpos (R x)) := by
  have hp := hpos x
  have he : r x = (r x-1)+1 := by omega
  unfold columnSum
  conv_lhs => arg 1; rw [he,Finset.sum_range_succ]
  simp only [Function.comp_apply,step_point_top]
  have hs : (∑ j ∈ Finset.range (r x-1), f (step R r hpos (point r hpos (x,j)))) =
      ∑ j ∈ Finset.range (r x-1), f (point r hpos (x,j+1)) := by
    apply Finset.sum_congr rfl
    intro j hj
    rw [step_point R r hpos x j (by have := Finset.mem_range.mp hj; omega)]
  rw [hs]
  conv_rhs => arg 1; rw [he,Finset.sum_range_succ']
  rw [point_zero]
  ac_rfl

/-- Integrating the column endpoint identity gives stationarity up to the
same base contribution. No tower invariance is assumed. -/
theorem lintegral_step_add (μ : Measure X) [SFinite μ] (R : X ≃ᵐ X)
    (hR : MeasurePreserving R μ μ) (r : X → ℕ) (hr : Measurable r)
    (hpos : ∀ x, 0 < r x) (f : Space r → ENNReal) (hf : Measurable f) :
    (∫⁻ z, f (step R r hpos z) ∂towerMeasure μ r) + (∫⁻ x, f (base r hpos x) ∂μ) =
      (∫⁻ z, f z ∂towerMeasure μ r) + (∫⁻ x, f (base r hpos x) ∂μ) := by
  have hm := measurable_columnSum r hr hpos f hf
  have hs := measurable_columnSum r hr hpos (f ∘ step R r hpos)
    (hf.comp (measurable_step R r hr hpos))
  have hb := hf.comp (measurable_base r hpos)
  have he := lintegral_congr (μ := μ) (columnSum_step R r hpos f)
  have hbase := hR.lintegral_comp hb
  simp only [Function.comp_apply] at hbase
  rw [lintegral_add_left hs _,lintegral_add_left hm _,hbase] at he
  have hstep := lintegral_towerMeasure μ r hr hpos _ (hf.comp (measurable_step R r hr hpos))
  simp only [Function.comp_apply] at hstep
  rw [hstep,lintegral_towerMeasure μ r hr hpos f hf]
  exact he

/-- The actual tower step preserves its literal product-counting measure. -/
theorem towerMeasure_preserving (μ : Measure X) [IsFiniteMeasure μ] (R : X ≃ᵐ X)
    (hR : MeasurePreserving R μ μ) (r : X → ℕ) (hr : Measurable r)
    (hpos : ∀ x, 0 < r x) :
    MeasurePreserving (step R r hpos) (towerMeasure μ r) (towerMeasure μ r) := by
  refine ⟨measurable_step R r hr hpos,?_⟩
  apply Measure.ext
  intro A hA
  rw [Measure.map_apply (measurable_step R r hr hpos) hA]
  let f : Space r → ENNReal := A.indicator (fun _ => 1)
  have hf : Measurable f := measurable_const.indicator hA
  have he := lintegral_step_add μ R hR r hr hpos f hf
  have ht : (fun z => f (step R r hpos z)) =
      ((step R r hpos) ⁻¹' A).indicator (fun _ => (1 : ENNReal)) := by
    funext z
    rfl
  have hb : (fun x => f (base r hpos x)) =
      ((base r hpos) ⁻¹' A).indicator (fun _ => (1 : ENNReal)) := by
    funext x
    rfl
  rw [ht,hb,lintegral_indicator_const ((measurable_step R r hr hpos) hA),
    lintegral_indicator_const ((measurable_base r hpos) hA)] at he
  change _ + _ = (∫⁻ z, A.indicator (fun _ => (1 : ENNReal)) z ∂towerMeasure μ r) + _ at he
  rw [lintegral_indicator_const hA] at he
  simp only [one_mul] at he
  exact (ENNReal.add_left_inj (measure_ne_top μ _)).mp he

/-- Multiplication by the actual normalization preserves the proved invariance.
Boundedness is used separately to prove this measure is a probability. -/
theorem probability_preserving (μ : Measure X) [IsFiniteMeasure μ] (R : X ≃ᵐ X)
    (hR : MeasurePreserving R μ μ) (r : X → ℕ) (hr : Measurable r)
    (hpos : ∀ x, 0 < r x) :
    MeasurePreserving (equiv R r hr hpos) (probability μ r) (probability μ r) := by
  have ht := towerMeasure_preserving μ R hR r hr hpos
  refine ⟨(equiv R r hr hpos).measurable,?_⟩
  change Measure.map (step R r hpos) (_ • towerMeasure μ r) = _ • towerMeasure μ r
  rw [Measure.map_smul,ht.map_eq]

end Foundations.Entropy.IntegerRoofTower


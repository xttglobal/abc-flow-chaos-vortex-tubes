/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.RotationSkewProduct
import Mathlib.MeasureTheory.Function.Floor

/-! A measurable finite circle quantizer with its actual metric error.
The half-open convention is [0,δ), including the seam at zero. -/
noncomputable section
open MeasureTheory Set
open scoped BigOperators ENNReal
namespace Foundations.Entropy.CircleGrid
variable (δ : ℝ) [Fact (0 < δ)]

def phase (u : AddCircle δ) : ℝ := (AddCircle.equivIco δ 0 u).val

theorem phase_mem (u : AddCircle δ) : phase δ u ∈ Ico 0 δ := by
  simpa only [phase,zero_add] using (AddCircle.equivIco δ 0 u).property

@[simp] theorem coe_phase (u : AddCircle δ) : ((phase δ u : ℝ) : AddCircle δ) = u :=
  AddCircle.coe_equivIco

theorem measurable_phase : Measurable (phase δ) :=
  measurable_subtype_coe.comp (AddCircle.measurableEquivIco δ 0).measurable

theorem index_lt (Q : ℕ) (hQ : 0 < Q) (u : AddCircle δ) :
    ⌊(Q : ℝ) * phase δ u / δ⌋₊ < Q := by
  have hδ : 0 < δ := Fact.out
  have hQr : (0 : ℝ) < Q := Nat.cast_pos.mpr hQ
  apply (Nat.floor_lt (div_nonneg (mul_nonneg hQr.le (phase_mem δ u).1) hδ.le)).mpr
  apply (div_lt_iff₀ hδ).mpr
  exact mul_lt_mul_of_pos_left (phase_mem δ u).2 hQr

def quantize (Q : ℕ) (hQ : 0 < Q) (u : AddCircle δ) : Fin Q :=
  ⟨⌊(Q : ℝ) * phase δ u / δ⌋₊,index_lt δ Q hQ u⟩

theorem measurable_quantize (Q : ℕ) (hQ : 0 < Q) : Measurable (quantize δ Q hQ) := by
  apply measurable_to_countable'
  intro j
  have h := (((measurable_phase δ).const_mul (Q : ℝ)).div_const δ).nat_floor
    (measurableSet_singleton j.val)
  simpa only [Set.preimage,Set.mem_singleton_iff,quantize,Fin.ext_iff] using h

def representative (Q : ℕ) (j : Fin Q) : AddCircle δ := ↑(δ * j.val / Q : ℝ)

/-- The real representative error lies in the exact half-open grid cell. -/
theorem phase_error (Q : ℕ) (hQ : 0 < Q) (u : AddCircle δ) :
    phase δ u - δ * (quantize δ Q hQ u).val / Q ∈ Ico 0 (δ / Q) := by
  have hδ : 0 < δ := Fact.out
  have hQr : (0 : ℝ) < Q := Nat.cast_pos.mpr hQ
  have hn := Nat.floor_le (div_nonneg (mul_nonneg hQr.le (phase_mem δ u).1) hδ.le)
  have hx := Nat.lt_floor_add_one ((Q : ℝ) * phase δ u / δ)
  have hn' := (le_div_iff₀ hδ).mp hn
  have hx' := (div_lt_iff₀ hδ).mp hx
  change 0 ≤ phase δ u - δ * (⌊(Q : ℝ) * phase δ u / δ⌋₊ : ℝ) / Q ∧
    phase δ u - δ * (⌊(Q : ℝ) * phase δ u / δ⌋₊ : ℝ) / Q < δ / Q
  constructor
  · apply sub_nonneg.mpr
    apply (div_le_iff₀ hQr).mpr
    nlinarith
  · rw [sub_lt_iff_lt_add,← add_div]
    apply (lt_div_iff₀ hQr).mpr
    nlinarith

/-- Quotient distance can only improve the representative error. -/
theorem dist_quantize (Q : ℕ) (hQ : 0 < Q) (u : AddCircle δ) :
    dist u (representative δ Q (quantize δ Q hQ u)) ≤ δ / Q := by
  have herr := phase_error δ Q hQ u
  calc
    _ = dist ((phase δ u : ℝ) : AddCircle δ) (representative δ Q (quantize δ Q hQ u)) := by rw [coe_phase]
    _ = ‖(((phase δ u - δ * (quantize δ Q hQ u).val / Q : ℝ)) : AddCircle δ)‖ := by
      rw [dist_eq_norm]
      rfl
    _ ≤ ‖phase δ u - δ * (quantize δ Q hQ u).val / Q‖ := QuotientAddGroup.norm_mk_le_norm
    _ ≤ δ / Q := by simpa only [Real.norm_eq_abs,abs_of_nonneg herr.1] using herr.2.le

/-- Quantizing the two summands produces at most twice the grid error. -/
theorem dist_add_quantize (Q : ℕ) (hQ : 0 < Q) (u v : AddCircle δ) :
    dist (u+v) (representative δ Q (quantize δ Q hQ u) +
      representative δ Q (quantize δ Q hQ v)) ≤ 2*δ/Q := by
  have h := (dist_add_add_le u v _ _).trans
    (add_le_add (dist_quantize δ Q hQ u) (dist_quantize δ Q hQ v))
  exact h.trans_eq (by ring)

/-- Normalized Haar mass of a closed ball is bounded by length/circumference. -/
theorem probability_closedBall_le (u : AddCircle δ) (r : ℝ) (hr : 0 ≤ r) :
    (RotationSkewProduct.circleProbability δ (_root_.Metric.closedBall u r)).toReal ≤ 2*r/δ := by
  have hδ : 0 < δ := Fact.out
  rw [RotationSkewProduct.circleProbability,Measure.smul_apply,smul_eq_mul,
    AddCircle.volume_closedBall,ENNReal.toReal_mul,ENNReal.toReal_inv,
    ENNReal.toReal_ofReal hδ.le,ENNReal.toReal_ofReal (le_min hδ.le (mul_nonneg (by norm_num) hr))]
  simpa only [div_eq_mul_inv,mul_comm] using
    mul_le_mul_of_nonneg_left (min_le_right δ (2*r)) (inv_nonneg.mpr hδ.le)

/-- A finite family of boundary points has an explicitly small exceptional neighborhood. -/
theorem probability_boundary_le (B : Finset (AddCircle δ)) (r : ℝ) (hr : 0 ≤ r) :
    (RotationSkewProduct.circleProbability δ
      (⋃ b ∈ B, _root_.Metric.closedBall b r)).toReal ≤ B.card * (2*r/δ) := by
  letI := RotationSkewProduct.circleProbability_isProbability δ
  let μ := RotationSkewProduct.circleProbability δ
  have h := measure_biUnion_finset_le (μ := μ) B (fun b => _root_.Metric.closedBall b r)
  have hs : (∑ b ∈ B, μ (_root_.Metric.closedBall b r)) ≠ ∞ := by
    exact ENNReal.sum_ne_top.mpr (fun b _ => measure_ne_top μ _)
  have ht := ENNReal.toReal_mono hs h
  rw [ENNReal.toReal_sum (fun b _ => measure_ne_top μ _)] at ht
  exact ht.trans (by
    simpa using Finset.sum_le_sum (fun b (_ : b ∈ B) => probability_closedBall_le δ b r hr))

end Foundations.Entropy.CircleGrid

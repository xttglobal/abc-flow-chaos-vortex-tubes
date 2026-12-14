/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Suspension.IntegerTowerHistory
import Foundations.Entropy.Metric.WindowRate

/-! The full metric entropy formula for the literal bounded integer-roof tower.
The upper bound encodes every finite tower observable in finite column data. -/
noncomputable section
open MeasureTheory Set
open scoped ENNReal
namespace Foundations.Entropy.IntegerRoofTower
variable {X A J : Type*} [MeasurableSpace X]

/-- Two points with the same present and past markers have the same current
level and the same column label. -/
theorem same_column_history (R : X ≃ᵐ X) (r : X → ℕ) (hpos : ∀ x, 0 < r x)
    (K : ℕ) (hK : ∀ x, r x ≤ K) (γ : X → A) (x y : X) (j k : ℕ)
    (hj : j < r x) (hk : k < r y)
    (he : ∀ d : ℕ, d ≤ K →
      code r γ ((prev R r hpos)^[d] ⟨(x,j),hj⟩) =
        code r γ ((prev R r hpos)^[d] ⟨(y,k),hk⟩)) :
    j = k ∧ γ x = γ y := by
  have hjK : j ≤ K := (hj.trans_le (hK x)).le
  have hkK : k ≤ K := (hk.trans_le (hK y)).le
  have hjk : j = k := by
    rcases lt_trichotomy j k with h | h | h
    · have hh := he j hjK
      rw [prev_iterate_level R r hpos x j hj j le_rfl,
        prev_iterate_level R r hpos y k hk j h.le] at hh
      simp [code,show k-j ≠ 0 by omega] at hh
    · exact h
    · have hh := he k hkK
      rw [prev_iterate_level R r hpos x j hj k h.le,
        prev_iterate_level R r hpos y k hk k le_rfl] at hh
      simp [code,show j-k ≠ 0 by omega] at hh
  refine ⟨hjk,?_⟩
  subst k
  have hh := he j hjK
  rw [prev_iterate_level R r hpos x j hj j le_rfl,
    prev_iterate_level R r hpos y j hk j le_rfl] at hh
  simpa [code] using hh

/-- Column labels storing the value at each valid level recover the current
observable from the present code and the preceding K symbols. -/
theorem history_determines_observable (R : X ≃ᵐ X) (r : X → ℕ) (hpos : ∀ x, 0 < r x)
    (K : ℕ) (hK : ∀ x, r x ≤ K) (γ : X → A) (η : Space r → J)
    (hcolumn : ∀ (x y : X) (j : ℕ) (hx : j < r x) (hy : j < r y),
      γ x = γ y → η ⟨(x,j),hx⟩ = η ⟨(y,j),hy⟩)
    (z w : Space r) (he : ∀ d : ℕ, d ≤ K →
      code r γ ((prev R r hpos)^[d] z) = code r γ ((prev R r hpos)^[d] w)) : η z = η w := by
  rcases z with ⟨⟨x,j⟩,hj⟩
  rcases w with ⟨⟨y,k⟩,hk⟩
  change j < r x at hj
  change k < r y at hk
  obtain ⟨hjk,hxy⟩ := same_column_history R r hpos K hK γ x y j k hj hk he
  subst k
  exact hcolumn x y j hj hk hxy

/-- A symmetric radius-K code window supplies every time in [-K,0]. -/
theorem window_determines_observable (R : X ≃ᵐ X) (r : X → ℕ) (hr : Measurable r)
    (hpos : ∀ x, 0 < r x) (K : ℕ) (hK : ∀ x, r x ≤ K) (γ : X → A) (η : Space r → J)
    (hcolumn : ∀ (x y : X) (j : ℕ) (hx : j < r x) (hy : j < r y),
      γ x = γ y → η ⟨(x,j),hx⟩ = η ⟨(y,j),hy⟩)
    (z w : Space r)
    (he : Metric.window (equiv R r hr hpos) (code r γ) K z =
      Metric.window (equiv R r hr hpos) (code r γ) K w) : η z = η w := by
  apply history_determines_observable R r hpos K hK γ η hcolumn z w
  intro d hd
  have hi : K-d < 2*K+1 := by omega
  have hh := congrFun he ⟨K-d,hi⟩
  change code r γ (Metric.iterateZ (equiv R r hr hpos) (((K-d : ℕ) : ℤ)-K) z) =
    code r γ (Metric.iterateZ (equiv R r hr hpos) (((K-d : ℕ) : ℤ)-K) w) at hh
  have ht : ((K-d : ℕ) : ℤ)-K = -(d : ℤ) := by omega
  rw [ht,Metric.iterateZ_neg_nat] at hh
  exact hh

/-- A bounded integer roof is encoded by a genuinely finite alphabet. -/
def roofLabel (K n : ℕ) : Fin (K+1) := ⟨min n K,Nat.lt_succ_of_le (Nat.min_le_right _ _)⟩

@[simp] theorem roofLabel_val (K n : ℕ) (hn : n ≤ K) : (roofLabel K n).val = n :=
  Nat.min_eq_left hn

def columnLabel (r : X → ℕ) (hpos : ∀ x, 0 < r x) (K : ℕ) (η : Space r → J) (x : X) :
    Fin (K+1) × (Fin K → J) :=
  (roofLabel K (r x),fun j => η (point r hpos (x,j.val)))

omit [MeasurableSpace X] in
theorem columnLabel_roof (r : X → ℕ) (hpos : ∀ x, 0 < r x) (K : ℕ)
    (hK : ∀ x, r x ≤ K) (η : Space r → J) (x : X) :
    (columnLabel r hpos K η x).1.val = r x := roofLabel_val K (r x) (hK x)

omit [MeasurableSpace X] in
theorem columnLabel_recovers (r : X → ℕ) (hpos : ∀ x, 0 < r x) (K : ℕ)
    (hK : ∀ x, r x ≤ K) (η : Space r → J)
    (x y : X) (j : ℕ) (hx : j < r x) (hy : j < r y)
    (he : columnLabel r hpos K η x = columnLabel r hpos K η y) :
    η ⟨(x,j),hx⟩ = η ⟨(y,j),hy⟩ := by
  have hj : j < K := hx.trans_le (hK x)
  have hh := congrFun (congrArg Prod.snd he) ⟨j,hj⟩
  simpa only [columnLabel,point,dif_pos hx,dif_pos hy] using hh

theorem exists_column_decoder [Nonempty J] (R : X ≃ᵐ X) (r : X → ℕ) (hr : Measurable r)
    (hpos : ∀ x, 0 < r x) (K : ℕ) (hK : ∀ x, r x ≤ K) (η : Space r → J) :
    ∃ g : (Fin (2*K+1) → Option (Fin (K+1) × (Fin K → J))) → J,
      g ∘ Metric.window (equiv R r hr hpos) (code r (columnLabel r hpos K η)) K = η := by
  have hf : Function.FactorsThrough η
      (Metric.window (equiv R r hr hpos) (code r (columnLabel r hpos K η)) K) := by
    intro z w he
    exact window_determines_observable R r hr hpos K hK (columnLabel r hpos K η) η
      (columnLabel_recovers r hpos K hK η) z w he
  obtain ⟨g,hg⟩ := (Function.factorsThrough_iff η).mp hf
  exact ⟨g,hg.symm⟩

variable [Fintype J] [Nonempty J] [MeasurableSpace J] [DiscreteMeasurableSpace J]

omit [Fintype J] [Nonempty J] [DiscreteMeasurableSpace J] in
theorem measurable_columnLabel (r : X → ℕ) (hr : Measurable r) (hpos : ∀ x, 0 < r x)
    (K : ℕ) (η : Space r → J) (hη : Measurable η) : Measurable (columnLabel r hpos K η) :=
  ((measurable_of_countable (roofLabel K)).comp hr).prodMk
    (measurable_pi_lambda _ (fun j : Fin K => by
      have hj : Measurable (fun x : X => (x,j.val)) := measurable_id.prodMk measurable_const
      exact hη.comp ((measurable_point r hr hpos).comp hj)))

/-- Every finite tower observable has rate bounded by a marked code recording
all values in a column and the roof, with the same reciprocal-mean factor. -/
theorem partitionEntropyRate_le_column (μ : Measure X) [IsProbabilityMeasure μ]
    (R : X ≃ᵐ X) (hR : MeasurePreserving R μ μ) (r : X → ℕ) (hr : Measurable r)
    (hpos : ∀ x, 0 < r x) (K : ℕ) (hK : ∀ x, r x ≤ K)
    (η : Space r → J) (hη : Measurable η) :
    letI := probability_isProbability μ r hr hpos K hK
    Metric.partitionEntropyRate (equiv R r hr hpos) (probability μ r) η
      (equiv R r hr hpos).measurable hη ≤
      (1 / (∫ x, (r x : ℝ) ∂μ)) *
        Metric.partitionEntropyRate R μ (columnLabel r hpos K η) R.measurable
          (measurable_columnLabel r hr hpos K η hη) := by
  letI := probability_isProbability μ r hr hpos K hK
  letI : MeasurableSpace (Option (Fin (K+1) × (Fin K → J))) := ⊤
  let γ := columnLabel r hpos K η
  have hγ : Measurable γ := measurable_columnLabel r hr hpos K η hη
  have ht := probability_preserving μ R hR r hr hpos
  obtain ⟨g,hg⟩ := exists_column_decoder R r hr hpos K hK η
  have h := Metric.partitionEntropyRate_relabel_le (equiv R r hr hpos) (probability μ r) ht
    (Metric.window (equiv R r hr hpos) (code r γ) K)
    (Metric.measurable_window _ _ (measurable_code r γ hγ) K) g
  have hg' : g ∘ Metric.window (equiv R r hr hpos) (code r γ) K = η := hg
  simp only [hg'] at h
  rw [Metric.partitionEntropyRate_window _ _ ht (code r γ) (measurable_code r γ hγ) K] at h
  rw [partitionEntropyRate_code μ R hR r hr hpos K hK γ hγ (fun a => a.1.val)
    (columnLabel_roof r hpos K hK η)] at h
  exact h

omit [Fintype J] [Nonempty J] [MeasurableSpace J] [DiscreteMeasurableSpace J] in
/-- The full, possibly infinite metric entropy of a bounded positive integer-roof
tower is the base metric entropy divided by the actual mean roof. -/
theorem metricEntropy_tower (μ : Measure X) [IsProbabilityMeasure μ]
    (R : X ≃ᵐ X) (hR : MeasurePreserving R μ μ) (r : X → ℕ) (hr : Measurable r)
    (hpos : ∀ x, 0 < r x) (K : ℕ) (hK : ∀ x, r x ≤ K) :
    letI := probability_isProbability μ r hr hpos K hK
    Metric.metricEntropy (equiv R r hr hpos) (probability μ r) (equiv R r hr hpos).measurable =
      ENNReal.ofReal (1 / (∫ x, (r x : ℝ) ∂μ)) * Metric.metricEntropy R μ R.measurable := by
  letI := probability_isProbability μ r hr hpos K hK
  have hc : 0 ≤ 1 / (∫ x, (r x : ℝ) ∂μ) :=
    one_div_nonneg.mpr (zero_le_one.trans (roof_mean_bounds μ r hr hpos K hK).1)
  apply le_antisymm
  · apply Metric.metricEntropy_le
    intro k η hη
    calc
      _ ≤ ENNReal.ofReal ((1 / (∫ x, (r x : ℝ) ∂μ)) *
          Metric.partitionEntropyRate R μ (columnLabel r hpos K η) R.measurable
            (measurable_columnLabel r hr hpos K η hη)) :=
        ENNReal.ofReal_le_ofReal (partitionEntropyRate_le_column μ R hR r hr hpos K hK η hη)
      _ = ENNReal.ofReal (1 / (∫ x, (r x : ℝ) ∂μ)) *
          ENNReal.ofReal (Metric.partitionEntropyRate R μ (columnLabel r hpos K η) R.measurable
            (measurable_columnLabel r hr hpos K η hη)) := ENNReal.ofReal_mul hc
      _ ≤ _ := mul_le_mul_right (Metric.finite_partitionEntropyRate_le_metricEntropy R μ R.measurable
        (columnLabel r hpos K η) (measurable_columnLabel r hr hpos K η hη)) _
  · change ENNReal.ofReal (1 / (∫ x, (r x : ℝ) ∂μ)) * sSup _ ≤ _
    rw [ENNReal.mul_sSup]
    apply iSup_le
    intro v
    apply iSup_le
    rintro ⟨k,ξ,hξ,rfl⟩
    let γ : X → Fin (k+1) × Fin (K+1) := fun x => (ξ x,roofLabel K (r x))
    have hγ : Measurable γ := hξ.prodMk ((measurable_of_countable (roofLabel K)).comp hr)
    letI : MeasurableSpace (Option (Fin (k+1) × Fin (K+1))) := ⊤
    have hξγ := Metric.partitionEntropyRate_relabel_le R μ hR γ hγ Prod.fst
    change Metric.partitionEntropyRate R μ ξ R.measurable hξ ≤
      Metric.partitionEntropyRate R μ γ R.measurable hγ at hξγ
    have hcoded := Metric.finite_partitionEntropyRate_le_metricEntropy
      (equiv R r hr hpos) (probability μ r) (equiv R r hr hpos).measurable
      (code r γ) (measurable_code r γ hγ)
    rw [partitionEntropyRate_code μ R hR r hr hpos K hK γ hγ (fun a => a.2.val)
      (fun x => roofLabel_val K (r x) (hK x)),ENNReal.ofReal_mul hc] at hcoded
    exact (mul_le_mul_right (ENNReal.ofReal_le_ofReal hξγ) _).trans hcoded

end Foundations.Entropy.IntegerRoofTower


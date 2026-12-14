/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.ConditionalRelabeling
import Foundations.Entropy.Metric.InverseEntropy
import Mathlib.Analysis.Asymptotics.SpecificAsymptotics
import Mathlib.Topology.Order.MonotoneConvergence

/-! The finite conditional-entropy limit is the actual partition entropy rate.
Stationarity suffices; no ergodicity or invertibility is assumed. -/
noncomputable section
open MeasureTheory Filter Set
open scoped Topology BigOperators
namespace Foundations.Entropy.Metric
variable {X J : Type*} [MeasurableSpace X]
    [Fintype J] [MeasurableSpace J] [DiscreteMeasurableSpace J]

def conditionalNameEntropy (T : X → X) (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (hT : Measurable T) (hξ : Measurable ξ) (n : ℕ) : ℝ :=
  conditionalPartitionEntropy μ ξ (name T ξ n ∘ T) hξ
    ((measurable_name T hT ξ hξ n).comp hT)

def headTailName (n : ℕ) (w : Fin (n+1) → J) : J × (Fin n → J) :=
  (w 0,fun i => w i.succ)

omit [Fintype J] [MeasurableSpace J] [DiscreteMeasurableSpace J] in
theorem headTailName_injective (n : ℕ) : Function.Injective (headTailName (J := J) n) := by
  intro a b he
  funext i
  refine Fin.cases ?_ (fun j => ?_) i
  · exact congrArg Prod.fst he
  · exact congrFun (congrArg Prod.snd he) j

omit [MeasurableSpace X] [Fintype J] [MeasurableSpace J] [DiscreteMeasurableSpace J] in
theorem headTailName_name (T : X → X) (ξ : X → J) (n : ℕ) :
    headTailName n ∘ name T ξ (n+1) = fun x => (ξ x,(name T ξ n ∘ T) x) := by
  funext x
  apply Prod.ext
  · rfl
  · funext i
    change ξ ((T^[i.val+1]) x) = ξ ((T^[i.val]) (T x))
    rw [Function.iterate_succ_apply]

theorem conditionalNameEntropy_eq_sub (T : X → X) (μ : Measure X) [IsProbabilityMeasure μ]
    (hT : MeasurePreserving T μ μ) (ξ : X → J) (hξ : Measurable ξ) (n : ℕ) :
    conditionalNameEntropy T μ ξ hT.measurable hξ n =
      nameEntropy T μ ξ hT.measurable hξ (n+1) - nameEntropy T μ ξ hT.measurable hξ n := by
  have hj := partitionEntropy_relabel μ (name T ξ (n+1))
    (measurable_name T hT.measurable ξ hξ (n+1)) (headTailName n) (headTailName_injective n)
  have hf := congrArg entropy (observableLaw_pullback μ μ T hT.measurable hT.map_eq
    (name T ξ n) (measurable_name T hT.measurable ξ hξ n))
  simp only [headTailName_name] at hj
  rw [conditionalNameEntropy,conditionalPartitionEntropy_eq_sub]
  exact congrArg₂ (fun a b : ℝ => a-b) hj hf

theorem conditionalNameEntropy_nonneg (T : X → X) (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (hT : Measurable T) (hξ : Measurable ξ) (n : ℕ) :
    0 ≤ conditionalNameEntropy T μ ξ hT hξ n :=
  conditionalPartitionEntropy_nonneg μ ξ (name T ξ n ∘ T) hξ
    ((measurable_name T hT ξ hξ n).comp hT)

theorem conditionalNameEntropy_antitone (T : X → X) (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (hT : Measurable T) (hξ : Measurable ξ) :
    Antitone (conditionalNameEntropy T μ ξ hT hξ) := by
  apply antitone_nat_of_succ_le
  intro n
  let cut : (Fin (n+1) → J) → Fin n → J := fun w i => w i.castSucc
  have he : cut ∘ (name T ξ (n+1) ∘ T) = name T ξ n ∘ T := rfl
  have h := conditionalPartitionEntropy_map_conditioning_le μ ξ (name T ξ (n+1) ∘ T)
    hξ ((measurable_name T hT ξ hξ (n+1)).comp hT) cut
  simpa only [he,conditionalNameEntropy] using h

theorem sum_conditionalNameEntropy (T : X → X) (μ : Measure X) [IsProbabilityMeasure μ]
    (hT : MeasurePreserving T μ μ) (ξ : X → J) (hξ : Measurable ξ) (n : ℕ) :
    ∑ j ∈ Finset.range n, conditionalNameEntropy T μ ξ hT.measurable hξ j =
      nameEntropy T μ ξ hT.measurable hξ n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ,ih,conditionalNameEntropy_eq_sub T μ hT ξ hξ n]
    ring

/-- The decreasing finite future-conditional entropies converge to exactly
the original forward-name rate, including zero-length conditioning. -/
theorem tendsto_conditionalNameEntropy (T : X → X) (μ : Measure X) [IsProbabilityMeasure μ]
    (hT : MeasurePreserving T μ μ) (ξ : X → J) (hξ : Measurable ξ) :
    Tendsto (conditionalNameEntropy T μ ξ hT.measurable hξ) atTop
      (𝓝 (partitionEntropyRate T μ ξ hT.measurable hξ)) := by
  have hb : BddBelow (range (conditionalNameEntropy T μ ξ hT.measurable hξ)) := by
    refine ⟨0,?_⟩
    rintro v ⟨n,rfl⟩
    exact conditionalNameEntropy_nonneg T μ ξ hT.measurable hξ n
  have hc := tendsto_atTop_ciInf (conditionalNameEntropy_antitone T μ ξ hT.measurable hξ) hb
  have hs := hc.cesaro
  simp only [sum_conditionalNameEntropy T μ hT ξ hξ] at hs
  have hq : Tendsto (fun n : ℕ => nameEntropy T μ ξ hT.measurable hξ n / n)
      atTop (𝓝 (⨅ i, conditionalNameEntropy T μ ξ hT.measurable hξ i)) := by
    simpa only [div_eq_mul_inv,mul_comm] using hs
  have he := tendsto_nhds_unique hq (tendsto_nameEntropy_quotient T μ hT ξ hξ)
  exact he ▸ hc

/-- Each finite future-conditional entropy bounds the limiting rate from above. -/
theorem partitionEntropyRate_le_conditionalNameEntropy (T : X → X) (μ : Measure X)
    [IsProbabilityMeasure μ] (hT : MeasurePreserving T μ μ) (ξ : X → J)
    (hξ : Measurable ξ) (n : ℕ) :
    partitionEntropyRate T μ ξ hT.measurable hξ ≤
      conditionalNameEntropy T μ ξ hT.measurable hξ n :=
  (conditionalNameEntropy_antitone T μ ξ hT.measurable hξ).le_of_tendsto
    (tendsto_conditionalNameEntropy T μ hT ξ hξ) n

/-- Conditioning on the last n past symbols converges to the same forward rate.
The inverse is the actual measurable inverse, and stationarity is the only
measure-theoretic dynamical hypothesis. -/
theorem tendsto_past_conditionalNameEntropy (T : X ≃ᵐ X) (μ : Measure X)
    [IsProbabilityMeasure μ] (hT : MeasurePreserving T μ μ) (ξ : X → J)
    (hξ : Measurable ξ) :
    Tendsto (conditionalNameEntropy T.symm μ ξ T.symm.measurable hξ) atTop
      (𝓝 (partitionEntropyRate T μ ξ T.measurable hξ)) := by
  have h := tendsto_conditionalNameEntropy T.symm μ (MeasurePreserving.symm T hT) ξ hξ
  simpa only [partitionEntropyRate_inverse T μ hT ξ hξ] using h

end Foundations.Entropy.Metric


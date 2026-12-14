/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.RateComparison
import Foundations.Entropy.Metric.ConditionalContinuity

/-! Finite conditional data processing and approximation for one actual law.
No independence or generating-partition hypothesis is used. -/
set_option maxHeartbeats 800000
noncomputable section
open MeasureTheory
open scoped BigOperators
namespace Foundations.Entropy.Metric
variable {X J K L D : Type*} [MeasurableSpace X]
variable [Fintype J] [MeasurableSpace J] [DiscreteMeasurableSpace J]
variable [Fintype K] [MeasurableSpace K] [DiscreteMeasurableSpace K]
variable [Fintype L] [MeasurableSpace L] [DiscreteMeasurableSpace L]
variable [Fintype D] [MeasurableSpace D] [DiscreteMeasurableSpace D]

/-- A deterministic image of the first observable cannot increase its conditional entropy. -/
theorem conditionalPartitionEntropy_map_first_le (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (η : X → K) (hξ : Measurable ξ) (hη : Measurable η) (f : J → L) :
    conditionalPartitionEntropy μ (f ∘ ξ) η ((measurable_of_finite f).comp hξ) hη ≤
      conditionalPartitionEntropy μ ξ η hξ hη := by
  rw [conditionalPartitionEntropy_eq_sub,conditionalPartitionEntropy_eq_sub]
  exact sub_le_sub_right (partitionEntropy_map_le μ (fun x => (ξ x,η x))
    (hξ.prodMk hη) (fun z : J × K => (f z.1,z.2))) _

/-- The conditional chain rule uses the same actual joint law throughout. -/
theorem conditionalPartitionEntropy_chain (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (η : X → K) (ζ : X → L)
    (hξ : Measurable ξ) (hη : Measurable η) (hζ : Measurable ζ) :
    conditionalPartitionEntropy μ (fun x => (ξ x,η x)) ζ (hξ.prodMk hη) hζ =
      conditionalPartitionEntropy μ η ζ hη hζ +
      conditionalPartitionEntropy μ ξ (fun x => (η x,ζ x)) hξ (hη.prodMk hζ) := by
  let p := jointLaw μ (fun x => (ξ x,η x)) ζ (hξ.prodMk hη) hζ
  have h := conditional_chain_rule p
  have h1 : FiniteLaw.mapFirst Prod.snd p = jointLaw μ η ζ hη hζ := by
    exact (observableLaw_map μ _ _ _).symm
  have h2 : FiniteLaw.map (fun z : (J × K) × L => (z.1.1,(z.1.2,z.2))) p =
      jointLaw μ ξ (fun x => (η x,ζ x)) hξ (hη.prodMk hζ) := by
    exact (observableLaw_map μ _ _ _).symm
  rw [h1,h2] at h
  exact h

/-- Comparing ξ with an approximation η while retaining a third observable ζ. -/
theorem conditionalPartitionEntropy_triangle (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (η : X → K) (ζ : X → L)
    (hξ : Measurable ξ) (hη : Measurable η) (hζ : Measurable ζ) :
    conditionalPartitionEntropy μ ξ ζ hξ hζ ≤
      conditionalPartitionEntropy μ η ζ hη hζ + conditionalPartitionEntropy μ ξ η hξ hη := by
  have h1 := conditionalPartitionEntropy_map_first_le μ (fun x => (ξ x,η x)) ζ
    (hξ.prodMk hη) hζ Prod.fst
  have h2 := conditionalPartitionEntropy_map_conditioning_le μ ξ (fun x => (η x,ζ x))
    hξ (hη.prodMk hζ) Prod.fst
  have he := conditionalPartitionEntropy_chain μ ξ η ζ hξ hη hζ
  exact h1.trans (he.le.trans (add_le_add_right h2 _))

/-- Once ζ is known, decoding from (ζ,D) costs at most the entropy of D. -/
theorem conditionalPartitionEntropy_decode_le (μ : Measure X) [IsProbabilityMeasure μ]
    (ζ : X → K) (d : X → D) (hζ : Measurable ζ) (hd : Measurable d)
    (f : K × D → J) :
    conditionalPartitionEntropy μ (fun x => f (ζ x,d x)) ζ
      ((measurable_of_finite f).comp (hζ.prodMk hd)) hζ ≤ partitionEntropy μ d hd := by
  have h1 := conditionalPartitionEntropy_map_first_le μ (fun x => (ζ x,d x)) ζ
    (hζ.prodMk hd) hζ f
  have he : conditionalPartitionEntropy μ (fun x => (ζ x,d x)) ζ
      (hζ.prodMk hd) hζ = conditionalPartitionEntropy μ d ζ hd hζ := by
    rw [conditionalPartitionEntropy_eq_sub,conditionalPartitionEntropy_eq_sub]
    congr 1
    have hleft := partitionEntropy_relabel μ (fun x => (d x,ζ x)) (hd.prodMk hζ)
      (fun z : D × K => ((z.2,z.1),z.2)) (by
        intro a b hab
        apply Prod.ext
        · exact congrArg (fun z : (K × D) × K => z.1.2) hab
        · exact congrArg (fun z : (K × D) × K => z.2) hab)
    exact hleft
  rw [he] at h1
  exact h1.trans (conditionalPartitionEntropy_le μ d ζ hd hζ)

/-- A finite auxiliary alphabet gives a uniform conditional decoding cost. -/
theorem conditionalPartitionEntropy_decode_le_log_card (μ : Measure X) [IsProbabilityMeasure μ]
    (ζ : X → K) (d : X → D) (hζ : Measurable ζ) (hd : Measurable d)
    (f : K × D → J) :
    conditionalPartitionEntropy μ (fun x => f (ζ x,d x)) ζ
      ((measurable_of_finite f).comp (hζ.prodMk hd)) hζ ≤ Real.log (Fintype.card D) :=
  (conditionalPartitionEntropy_decode_le μ ζ d hζ hd f).trans
    (partitionEntropy_le_log_card μ d hd)

/-- Coordinate errors and a finite decoding variable control the whole conditional word. -/
theorem conditionalPartitionEntropy_approximate_word_le (μ : Measure X)
    [IsProbabilityMeasure μ] (n : ℕ) (ξ η : X → Fin n → J) (ζ : X → K) (d : X → D)
    (hξ : Measurable ξ) (hη : Measurable η) (hζ : Measurable ζ) (hd : Measurable d)
    (f : K × D → Fin n → J) (hdecode : ∀ x, η x = f (ζ x,d x))
    (ε : ℝ) (herr : ∀ i : Fin n, conditionalPartitionEntropy μ
      (fun x => ξ x i) (fun x => η x i) ((measurable_pi_apply i).comp hξ)
        ((measurable_pi_apply i).comp hη) ≤ ε) :
    conditionalPartitionEntropy μ ξ ζ hξ hζ ≤ Real.log (Fintype.card D) + n * ε := by
  have h1 := conditionalPartitionEntropy_triangle μ ξ η ζ hξ hη hζ
  have h2 : conditionalPartitionEntropy μ η ζ hη hζ ≤ Real.log (Fintype.card D) := by
    have he : η = fun x => f (ζ x,d x) := funext hdecode
    subst η
    exact conditionalPartitionEntropy_decode_le_log_card μ ζ d hζ hd f
  have h3 := conditionalPartitionEntropy_coordinates_le μ n ξ η hξ hη
  have h4 : (∑ i : Fin n, conditionalPartitionEntropy μ
      (fun x => ξ x i) (fun x => η x i) ((measurable_pi_apply i).comp hξ)
        ((measurable_pi_apply i).comp hη)) ≤ n * ε := by
    simpa using (Finset.sum_le_sum (fun i (_ : i ∈ Finset.univ) => herr i))
  exact h1.trans (add_le_add h2 (h3.trans h4))

/-- One tolerance for a fixed observable controls errors at every time.
The actual inverse removes the iterate before applying finite-law continuity. -/
theorem exists_uniform_iterate_disagreement_conditional_lt
    (μ : Measure X) [IsProbabilityMeasure μ] (T : X ≃ᵐ X)
    (hT : MeasurePreserving T μ μ) (ξ : X → J) (hξ : Measurable ξ)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ (n : ℕ) (ζ : X → J) (hζ : Measurable ζ),
      (μ {x | ξ ((T^[n]) x) ≠ ζ x}).toReal < δ →
      conditionalPartitionEntropy μ (ξ ∘ T^[n]) ζ (hξ.comp (T.measurable.iterate n)) hζ < ε := by
  obtain ⟨δ,hδ,hbound⟩ := exists_disagreement_conditional_lt μ ξ hξ ε hε
  refine ⟨δ,hδ,?_⟩
  intro n ζ hζ herr
  let θ : X → J := ζ ∘ T.symm^[n]
  have hθ : Measurable θ := hζ.comp (T.symm.measurable.iterate n)
  have hi : Function.LeftInverse (T.symm^[n]) (T^[n]) := T.left_inv.iterate n
  have hcomp : θ ∘ T^[n] = ζ := by
    funext x
    exact congrArg ζ (hi x)
  have hset : (T^[n]) ⁻¹' {x | ξ x ≠ θ x} = {x | ξ ((T^[n]) x) ≠ ζ x} := by
    ext x
    simp only [Set.mem_preimage,Set.mem_setOf_eq,θ,Function.comp_apply,hi x]
  have hm : μ {x | ξ x ≠ θ x} = μ {x | ξ ((T^[n]) x) ≠ ζ x} := by
    have hs : MeasurableSet {x | ξ x ≠ θ x} := (measurableSet_eq_fun hξ hθ).compl
    have he := (hT.iterate n).measure_preimage hs.nullMeasurableSet
    rw [hset] at he
    exact he.symm
  have hsmall := hbound θ hθ (by simpa only [hm] using herr)
  have he := conditionalPartitionEntropy_pullback μ μ (T^[n]) (T.measurable.iterate n)
    (hT.iterate n).map_eq ξ θ hξ hθ
  simpa only [hcomp] using he.trans_lt hsmall

end Foundations.Entropy.Metric


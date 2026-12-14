/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.CompactObservableCores
import Foundations.Entropy.Metric.FiniteOrbitCoverDecoder

/-! The actual finite-block entropy bound underlying Goodwyn comparison.
The spatial scale is selected once before every length and every orbit cover. -/
noncomputable section
open MeasureTheory Set
namespace Foundations.Entropy.Metric
variable {X J : Type*} [MetricSpace X] [CompactSpace X]
variable [MeasurableSpace X] [BorelSpace X]
variable [Fintype J] [Nonempty J] [MeasurableSpace J] [DiscreteMeasurableSpace J]

/-- Every finite orbit cover at one fixed scale bounds the actual name entropy,
with an arbitrarily small error per coordinate. No inverse is required. -/
theorem exists_scale_nameEntropy_le_cover (μ : Measure X) [IsProbabilityMeasure μ]
    (T : X → X) (hTc : Continuous T) (hT : MeasurePreserving T μ μ)
    (ξ : X → J) (hξ : Measurable ξ) (ε : ℝ) (hε : 0 < ε) :
    ∃ ρ : ℝ, 0 < ρ ∧ ∀ (n q : ℕ) (c : Fin (q+1) → X),
      (∀ x, ∃ b, ∀ i : Fin n, dist (T^[i.val] x) (T^[i.val] (c b)) < ρ) →
      nameEntropy T μ ξ hT.measurable hξ n ≤ Real.log (q+1 : ℕ) + n*ε := by
  classical
  obtain ⟨δ,hδ,htolerance⟩ := exists_endomorphism_iterate_disagreement_conditional_lt
    μ T hT ξ hξ ε hε
  obtain ⟨K,ρ,hK,hcompact,hbad,hρ,hsep⟩ :=
    exists_separated_compact_observable_cores μ ξ hξ δ hδ
  have hB : MeasurableSet ((⋃ j, K j)ᶜ) :=
    (MeasurableSet.iUnion (fun j => (hcompact j).isClosed.measurableSet)).compl
  refine ⟨ρ,hρ,?_⟩
  intro n q c hcover
  obtain ⟨β,d,hβ,herror⟩ := exists_finite_orbit_cover_decoder T hTc ξ K hK ρ hsep n q c hcover
  let η : X → Fin n → J := d ∘ β
  have hη : Measurable η := (measurable_of_finite d).comp hβ
  have hname := measurable_name T hT.measurable ξ hξ n
  have herr : ∀ i : Fin n, conditionalPartitionEntropy μ
      (fun x => name T ξ n x i) (fun x => η x i)
      ((measurable_pi_apply i).comp hname) ((measurable_pi_apply i).comp hη) ≤ ε := by
    intro i
    have hsmall : μ {x | ξ (T^[i.val] x) ≠ d (β x) i} < ENNReal.ofReal δ := by
      apply (measure_mono (herror i)).trans_lt
      rw [(hT.iterate i.val).measure_preimage hB.nullMeasurableSet]
      exact hbad
    exact (htolerance i.val (fun x => η x i) ((measurable_pi_apply i).comp hη)
      (ENNReal.toReal_lt_of_lt_ofReal hsmall)).le
  have hcond : conditionalPartitionEntropy μ (name T ξ n) β hname hβ ≤ n*ε := by
    have h := conditionalPartitionEntropy_approximate_word_le μ n (name T ξ n) η β
      (fun _ : X => ()) hname hη hβ measurable_const
      (fun z : Fin (q+1) × Unit => d z.1) (fun _ => rfl) ε herr
    simpa using h
  have hbound := (partitionEntropy_le_add_conditional μ (name T ξ n) β hname hβ).trans
    (add_le_add (partitionEntropy_le_log_card μ β hβ) hcond)
  simpa only [nameEntropy,Fintype.card_fin] using hbound

end Foundations.Entropy.Metric

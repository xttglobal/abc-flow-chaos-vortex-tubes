/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.ConditionalContinuity

/-! Conditional entropy of a marked branch whose status is decoded by the
conditioning label. Null labels and a zero-mass sentinel branch are included. -/
noncomputable section
open scoped BigOperators Classical
namespace Foundations.Entropy
open FiniteLaw Metric
variable {J K : Type*} [Fintype J] [Fintype K]

/-- Zero joint masses contribute zero, so the support sum extends to all labels. -/
theorem condEntropy_eq_sum_univ (p : FiniteLaw (J × K)) :
    condEntropy p = ∑ z, p.mass z * Real.log ((snd p).mass z.2 / p.mass z) := by
  rw [condEntropy_eq_sum]
  apply Finset.sum_subset (Finset.subset_univ _)
  intro z _ hz
  simp [(mass_eq_zero p z).mpr hz]

/-- The marked branch has scaled joint law q, and its conditioning labels never
occur on the sentinel branch. There is no extra branch-entropy term. -/
theorem condEntropy_sentinel (p : FiniteLaw (Option J × K)) (q : FiniteLaw (J × K))
    (c : ℝ) (hc : 0 < c)
    (hsome : ∀ j k, p.mass (some j,k) = c * q.mass (j,k))
    (hsep : ∀ k, (snd q).mass k ≠ 0 → p.mass (none,k) = 0) :
    condEntropy p = c * condEntropy q := by
  have hm (k : K) : (snd p).mass k = p.mass (none,k) + c * (snd q).mass k := by
    rw [finiteLaw_mass_snd_univ, Fintype.sum_option, finiteLaw_mass_snd_univ]
    simp only [hsome, Finset.mul_sum]
  have hnone (k : K) : p.mass (none,k) * Real.log ((snd p).mass k / p.mass (none,k)) = 0 := by
    by_cases hz : p.mass (none,k) = 0
    · simp [hz]
    · have hq : (snd q).mass k = 0 := by
        by_contra h
        exact hz (hsep k h)
      simp [hm k,hq,div_self hz]
  have hterm (j : J) (k : K) :
      p.mass (some j,k) * Real.log ((snd p).mass k / p.mass (some j,k)) =
        c * (q.mass (j,k) * Real.log ((snd q).mass k / q.mass (j,k))) := by
    by_cases hz : q.mass (j,k) = 0
    · simp [hsome,hz]
    · have hj : (j,k) ∈ q.support := by
        by_contra h
        exact hz ((mass_eq_zero q (j,k)).mpr h)
      have hk : k ∈ (snd q).support := by
        simpa only [snd,support_map] using Finset.mem_image_of_mem Prod.snd hj
      have hk0 : (snd q).mass k ≠ 0 := ((snd q).mass_pos hk).ne'
      rw [hm k,hsep k hk0,zero_add,hsome,mul_div_mul_left _ _ hc.ne']
      ring
  rw [condEntropy_eq_sum_univ,condEntropy_eq_sum_univ,Fintype.sum_prod_type,
    Fintype.sum_option,Fintype.sum_prod_type]
  simp only [hnone,Finset.sum_const_zero,zero_add,hterm,Finset.mul_sum]

namespace Metric
open MeasureTheory Set
variable {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]
variable [MeasurableSpace J] [DiscreteMeasurableSpace J]
variable [MeasurableSpace K] [DiscreteMeasurableSpace K]
variable [MeasurableSpace (Option J)] [DiscreteMeasurableSpace (Option J)]

/-- A literal restriction law transfers the marked-branch decomposition to
actual measurable observables. The sentinel status must be determined by the
conditioning label. The complementary branch need not have positive mass. -/
theorem conditionalPartitionEntropy_sentinel_of_restrict
    (μ : Measure X) (ν : Measure Y) [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (b : X → Y) (hb : Measurable b) (γ : X → J) (hγ : Measurable γ)
    (C : Y → Option J) (hC : Measurable C) (η : Y → K) (hη : Measurable η)
    (d : K → Bool) (hdecode : ∀ y, C y = none ↔ d (η y) = false)
    (hbase : ∀ x, C (b x) = some (γ x)) (c : ℝ) (hc : 0 < c)
    (hrestrict : ν.restrict {y | C y ≠ none} = ENNReal.ofReal c • μ.map b) :
    conditionalPartitionEntropy ν C η hC hη =
      c * conditionalPartitionEntropy μ γ (η ∘ b) hγ (hη.comp hb) := by
  apply condEntropy_sentinel _ _ c hc
  · intro j k
    let A := (fun y => (C y,η y)) ⁻¹' {(some j,k)}
    have hA : MeasurableSet A := (hC.prodMk hη) (measurableSet_singleton _)
    have hsub : A ⊆ {y | C y ≠ none} := by
      intro y hy
      have he : C y = some j := congrArg Prod.fst hy
      simp [he]
    have he : ν A = ENNReal.ofReal c * μ (b ⁻¹' A) := by
      calc
        ν A = ν.restrict {y | C y ≠ none} A := by
          rw [Measure.restrict_apply hA,inter_eq_left.mpr hsub]
        _ = _ := by
          rw [hrestrict,Measure.smul_apply,smul_eq_mul,Measure.map_apply hb hA]
    have hpre : b ⁻¹' A = (fun x => (γ x,(η ∘ b) x)) ⁻¹' {(j,k)} := by
      ext x
      simp only [A,mem_preimage,mem_singleton_iff,Prod.mk.injEq,hbase,
        Option.some.injEq,Function.comp_apply]
    simp only [jointLaw,observableLaw_mass]
    change (ν A).toReal = _
    rw [he,hpre,ENNReal.toReal_mul,ENNReal.toReal_ofReal hc.le]
  · intro k hk
    by_cases hd : d k = false
    · have he : (η ∘ b) ⁻¹' {k} = ∅ := by
        apply eq_empty_iff_forall_notMem.mpr
        intro x hx
        have hηx : η (b x) = k := hx
        have hn := (hdecode (b x)).mpr (hηx ▸ hd)
        rw [hbase] at hn
        cases hn
      have hz : (snd (jointLaw μ γ (η ∘ b) hγ (hη.comp hb))).mass k = 0 := by
        rw [jointLaw_snd,observableLaw_mass,he,measure_empty,ENNReal.toReal_zero]
      exact (hk hz).elim
    · have he : (fun y => (C y,η y)) ⁻¹' {(none,k)} = ∅ := by
        apply eq_empty_iff_forall_notMem.mpr
        intro y hy
        have hn : C y = none := congrArg Prod.fst hy
        have hηy : η y = k := congrArg Prod.snd hy
        exact hd (hηy ▸ (hdecode y).mp hn)
      simp only [jointLaw,observableLaw_mass,he,measure_empty,ENNReal.toReal_zero]

end Metric

end Foundations.Entropy


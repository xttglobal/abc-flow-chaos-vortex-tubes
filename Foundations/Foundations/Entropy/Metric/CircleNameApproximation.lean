/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.CircleProductApproximation
import Foundations.Entropy.Metric.ConditionalApproximation
import Foundations.Entropy.Metric.FactoredBlockRate

/-! One fixed phase quantizer controls the actual finite names of a circle
rotation skew product. Cumulative shifts are quantized, not rounded increments. -/
noncomputable section
open MeasureTheory
namespace Foundations.Entropy.CircleGrid
variable {X J : Type*} [MeasurableSpace X]
variable [Fintype J] [MeasurableSpace J] [DiscreteMeasurableSpace J]
variable (δ : ℝ) [Fact (0 < δ)]
local instance : IsProbabilityMeasure (RotationSkewProduct.circleProbability δ) :=
  RotationSkewProduct.circleProbability_isProbability δ

def rectangle (ξ : X → J) (m : ℕ) (hm : 0 < m) (z : X × AddCircle δ) : J × Fin m :=
  (ξ z.1,quantize δ m hm z.2)

theorem measurable_rectangle (ξ : X → J) (hξ : Measurable ξ) (m : ℕ) (hm : 0 < m) :
    Measurable (rectangle δ ξ m hm) :=
  (hξ.comp measurable_fst).prodMk ((measurable_quantize δ m hm).comp measurable_snd)

def baseWord (P : X ≃ᵐ X) (a : X → AddCircle δ) (ξ : X → J)
    (Q : ℕ) (hQ : 0 < Q) (N : ℕ) (x : X) : Fin N → J × Fin Q :=
  fun i => (ξ ((P^[i.val]) x),quantize δ Q hQ (RotationSkewProduct.cocycle P a i.val x))

theorem measurable_baseWord (P : X ≃ᵐ X) (a : X → AddCircle δ) (ha : Measurable a)
    (ξ : X → J) (hξ : Measurable ξ) (Q : ℕ) (hQ : 0 < Q) (N : ℕ) :
    Measurable (baseWord δ P a ξ Q hQ N) :=
  measurable_pi_lambda _ (fun i => (hξ.comp (P.measurable.iterate i.val)).prodMk
    ((measurable_quantize δ Q hQ).comp (RotationSkewProduct.measurable_cocycle P a ha i.val)))

def wordDecoder (m : ℕ) (hm : 0 < m) (Q N : ℕ)
    (z : (Fin N → J × Fin Q) × Fin Q) : Fin N → J × Fin m :=
  fun i => ((z.1 i).1,quantize δ m hm (representative δ Q z.2 + representative δ Q (z.1 i).2))

/-- Q is chosen once from the fixed rectangle observable and ε, before N.
The comparison base word for N then records the true cumulative cocycles. -/
theorem exists_uniform_name_bound (μ : Measure X) [IsProbabilityMeasure μ]
    (P : X ≃ᵐ X) (hP : MeasurePreserving P μ μ)
    (a : X → AddCircle δ) (ha : Measurable a) (ξ : X → J) (hξ : Measurable ξ)
    (m : ℕ) (hm : 0 < m) (ε : ℝ) (hε : 0 < ε) :
    ∃ (Q : ℕ) (hQ : 0 < Q), ∀ N : ℕ,
      Metric.conditionalPartitionEntropy (μ.prod (RotationSkewProduct.circleProbability δ))
        (Metric.name (RotationSkewProduct.equiv P a ha) (rectangle δ ξ m hm) N)
        (baseWord δ P a ξ Q hQ N ∘ Prod.fst)
        (Metric.measurable_name _ (RotationSkewProduct.equiv P a ha).measurable _
          (measurable_rectangle δ ξ hξ m hm) N)
        ((measurable_baseWord δ P a ha ξ hξ Q hQ N).comp measurable_fst) ≤ Real.log Q + N*ε := by
  let ν := μ.prod (RotationSkewProduct.circleProbability δ)
  let R := RotationSkewProduct.equiv P a ha
  have hR : MeasurePreserving R ν ν := RotationSkewProduct.circle_preserving μ δ P hP a ha
  let η := rectangle δ ξ m hm
  have hη : Measurable η := measurable_rectangle δ ξ hξ m hm
  obtain ⟨d,hd,huniform⟩ := Metric.exists_uniform_iterate_disagreement_conditional_lt ν R hR η hη ε hε
  obtain ⟨Q,hbig⟩ := exists_nat_gt (max (4*(m : ℝ)/d) 1)
  have hQr : (0 : ℝ) < Q := lt_of_lt_of_le zero_lt_one ((le_max_right _ _).trans hbig.le)
  have hQ : 0 < Q := Nat.cast_pos.mp hQr
  have hsmall : 4*(m : ℝ)/Q < d := by
    apply (div_lt_iff₀ hQr).mpr
    have h := (div_lt_iff₀ hd).mp ((le_max_left _ _).trans_lt hbig)
    nlinarith
  refine ⟨Q,hQ,?_⟩
  intro N
  let β := baseWord δ P a ξ Q hQ N
  have hβ : Measurable β := measurable_baseWord δ P a ha ξ hξ Q hQ N
  let D : X × AddCircle δ → Fin Q := quantize δ Q hQ ∘ Prod.snd
  have hD : Measurable D := (measurable_quantize δ Q hQ).comp measurable_snd
  let f := wordDecoder δ (J := J) m hm Q N
  let A : X × AddCircle δ → Fin N → J × Fin m := fun z => f (β z.1,D z)
  have hA : Measurable A := (measurable_of_finite f).comp ((hβ.comp measurable_fst).prodMk hD)
  have herr (i : Fin N) : Metric.conditionalPartitionEntropy ν
      (fun z => Metric.name R η N z i) (fun z => A z i)
      ((measurable_pi_apply i).comp (Metric.measurable_name R R.measurable η hη N))
      ((measurable_pi_apply i).comp hA) ≤ ε := by
    have hb := product_pair_disagreement_le δ μ m hm Q hQ
      (RotationSkewProduct.cocycle P a i.val) (RotationSkewProduct.measurable_cocycle P a ha i.val)
      (ξ ∘ P^[i.val])
    have he (z : X × AddCircle δ) : η ((R^[i.val]) z) =
        (ξ ((P^[i.val]) z.1),quantize δ m hm (z.2+RotationSkewProduct.cocycle P a i.val z.1)) := by
      dsimp [R]
      rw [RotationSkewProduct.iterate_equiv]
      simp only [η,rectangle,add_comm]
    have hdis : (ν {z | η ((R^[i.val]) z) ≠ A z i}).toReal < d := by
      have hb' : (ν {z | η ((R^[i.val]) z) ≠ A z i}).toReal ≤ 4*(m : ℝ)/Q := by
        simpa only [he,ν,A,f,β,D,wordDecoder,baseWord,approximateShift,Function.comp_apply] using hb
      exact hb'.trans_lt hsmall
    exact (huniform i.val (fun z => A z i) ((measurable_pi_apply i).comp hA) hdis).le
  have h := Metric.conditionalPartitionEntropy_approximate_word_le ν N
    (Metric.name R η N) A (β ∘ Prod.fst) D
    (Metric.measurable_name R R.measurable η hη N) hA (hβ.comp measurable_fst) hD f
    (fun _ => rfl) ε herr
  simpa only [Fintype.card_fin] using h

/-- Every actual finite base observable paired with a circle grid has rate
at most the full original base entropy. No ergodicity or finite entropy premise. -/
theorem rectangle_rate_le_base_entropy (μ : Measure X) [IsProbabilityMeasure μ]
    (P : X ≃ᵐ X) (hP : MeasurePreserving P μ μ)
    (a : X → AddCircle δ) (ha : Measurable a) (ξ : X → J) (hξ : Measurable ξ)
    (m : ℕ) (hm : 0 < m) :
    ENNReal.ofReal (Metric.partitionEntropyRate (RotationSkewProduct.equiv P a ha)
      (μ.prod (RotationSkewProduct.circleProbability δ)) (rectangle δ ξ m hm)
      (RotationSkewProduct.equiv P a ha).measurable (measurable_rectangle δ ξ hξ m hm)) ≤
      Metric.metricEntropy P μ P.measurable := by
  let ν := μ.prod (RotationSkewProduct.circleProbability δ)
  let R := RotationSkewProduct.equiv P a ha
  have hR : MeasurePreserving R ν ν := RotationSkewProduct.circle_preserving μ δ P hP a ha
  have hπ : ν.map Prod.fst = μ := by
    change (μ.prod (RotationSkewProduct.circleProbability δ)).map Prod.fst = μ
    rw [Measure.map_fst_prod,measure_univ,one_smul]
  have hsemi : Function.Semiconj Prod.fst R P := fun _ => rfl
  apply Metric.partitionEntropyRate_le_factor_of_block_approximation R P ν μ hR hP
    Prod.fst measurable_fst hπ hsemi (rectangle δ ξ m hm) (measurable_rectangle δ ξ hξ m hm)
  intro ε hε
  obtain ⟨Q,hQ,hbound⟩ := exists_uniform_name_bound δ μ P hP a ha ξ hξ m hm ε hε
  refine ⟨Real.log Q,?_⟩
  intro N _hN
  let B := Fin N → J × Fin Q
  let k := Fintype.card B
  let e : B → Fin (k+1) := fun b => (Fintype.equivFin B b).castSucc
  have he : Function.Injective e := by
    intro x y hxy
    apply (Fintype.equivFin B).injective
    exact Fin.ext (congrArg (fun z : Fin (k+1) => z.val) hxy)
  let β := baseWord δ P a ξ Q hQ N
  have hβ : Measurable β := measurable_baseWord δ P a ha ξ hξ Q hQ N
  have heβ : Measurable (e ∘ β) := (measurable_of_finite e).comp hβ
  refine ⟨k,e ∘ β,heβ,?_⟩
  have hc := Metric.conditionalPartitionEntropy_relabel_second ν
    (Metric.name R (rectangle δ ξ m hm) N) (β ∘ Prod.fst)
    (Metric.measurable_name R R.measurable _ (measurable_rectangle δ ξ hξ m hm) N)
    (hβ.comp measurable_fst) e he
  exact hc.le.trans (hbound N)

end Foundations.Entropy.CircleGrid


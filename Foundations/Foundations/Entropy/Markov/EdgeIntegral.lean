/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.Subshift
import Foundations.Entropy.Markov.FiniteIntegral

/-! Finite edge integrals and actual-factor roof inequalities.

These are finite simple-function integration and monotonicity, with the actual
path-law pushforward supplied by the factor.
No lift or factor existence is included in the hypotheses or conclusions. -/
noncomputable section
open scoped BigOperators
open MeasureTheory ProbabilityTheory Finset
namespace Foundations.Entropy.Markov
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]
  [MeasurableSpace I] [DiscreteMeasurableSpace I]

/-- The observed edge at coordinates zero and one. -/
def edgeMap (x : ℤ → I) : I × I := (x 0, x 1)
@[fun_prop] theorem measurable_edgeMap : Measurable (edgeMap (I := I)) := by fun_prop [edgeMap]

namespace Data
variable (D : Data I)
variable {X : Type*} [MeasurableSpace X] (μ : Measure X) (h : X → (ℤ → I))
  (hh : Measurable h) (hpush : μ.map h = D.pathLaw)
include hh hpush

/-- An actual pushforward to the path law forces unit mass on the source measure. -/
theorem factor_isProbability : IsProbabilityMeasure μ := by
  constructor
  have hu := congrArg (fun ν : Measure (ℤ → I) => ν Set.univ) hpush
  simpa [Measure.map_apply hh] using hu

/-- Edge fibres under an actual factor have the stationary transition mass. -/
theorem factor_edge_mass (i j : I) :
    μ {x | edgeMap (h x) = (i,j)} = ENNReal.ofReal (D.pi i * D.P i j) := by
  rw [← D.pathLaw_edge 0 i j, ← hpush, Measure.map_apply hh]
  · congr 1
    ext x
    simp [edgeMap]
  · exact (measurableSet_eq_fun (measurable_pi_apply _) measurable_const).inter
      (measurableSet_eq_fun (measurable_pi_apply _) measurable_const)

/-- Every signed finite edge observable is integrable on an actual factor. -/
theorem factor_edge_integrable (U : I → I → ℝ) :
    Integrable (fun x => U (h x 0) (h x 1)) μ := by
  haveI := D.factor_isProbability μ h hh hpush
  exact finite_observable_integrable μ (edgeMap ∘ h) (measurable_edgeMap.comp hh)
    (fun z => U z.1 z.2)

/-- The finite edge integral is derived from the actual factor pushforward. -/
theorem factor_edge_integral (U : I → I → ℝ) :
    (∫ x, U (h x 0) (h x 1) ∂μ) = ∑ i, ∑ j, D.pi i * D.P i j * U i j := by
  haveI := D.factor_isProbability μ h hh hpush
  have he := finite_observable_integral μ (edgeMap ∘ h) (measurable_edgeMap.comp hh)
    (fun z => U z.1 z.2)
  change (∫ x, U (h x 0) (h x 1) ∂μ) = _ at he
  rw [he, Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  dsimp only [Function.comp_apply, Prod.fst, Prod.snd]
  rw [D.factor_edge_mass μ h hh hpush, ENNReal.toReal_ofReal
    (mul_nonneg (D.hpi i).le (D.hP i j))]

/-- An integrable roof bounded by the actual edge observable has the finite weighted bound. -/
theorem meanRoof_le_edgeSum (τ : X → ℝ) (hτ : Integrable τ μ) (U : I → I → ℝ)
    (hbound : ∀ᵐ x ∂μ, τ x ≤ U (h x 0) (h x 1)) :
    (∫ x, τ x ∂μ) ≤ ∑ i, ∑ j, D.pi i * D.P i j * U i j := by
  rw [← D.factor_edge_integral μ h hh hpush U]
  exact integral_mono_ae hτ (D.factor_edge_integrable μ h hh hpush U) hbound

/-- Measurability, nonnegativity and a finite edge bound imply roof integrability. -/
theorem nonnegative_roof_integrable (τ : X → ℝ) (hτ : Measurable τ)
    (hnonneg : ∀ᵐ x ∂μ, 0 ≤ τ x) (U : I → I → ℝ)
    (hbound : ∀ᵐ x ∂μ, τ x ≤ U (h x 0) (h x 1)) : Integrable τ μ :=
  (D.factor_edge_integrable μ h hh hpush U).mono_nonneg hτ.aestronglyMeasurable hnonneg hbound

theorem meanRoof_le_edgeSum_nonnegative (τ : X → ℝ) (hτ : Measurable τ)
    (hnonneg : ∀ᵐ x ∂μ, 0 ≤ τ x) (U : I → I → ℝ)
    (hbound : ∀ᵐ x ∂μ, τ x ≤ U (h x 0) (h x 1)) :
    (∫ x, τ x ∂μ) ≤ ∑ i, ∑ j, D.pi i * D.P i j * U i j :=
  D.meanRoof_le_edgeSum μ h hh hpush τ
    (D.nonnegative_roof_integrable μ h hh hpush τ hτ hnonneg U hbound) U hbound

theorem meanRoof_le_edgeSum_pointwise (τ : X → ℝ) (hτ : Integrable τ μ) (U : I → I → ℝ)
    (hbound : ∀ x, τ x ≤ U (h x 0) (h x 1)) :
    (∫ x, τ x ∂μ) ≤ ∑ i, ∑ j, D.pi i * D.P i j * U i j :=
  D.meanRoof_le_edgeSum μ h hh hpush τ hτ U (Filter.Eventually.of_forall hbound)

omit hh hpush
/-- The ambient edge integral is the identity-factor specialization. -/
theorem edge_integral (U : I → I → ℝ) :
    (∫ x, U (x 0) (x 1) ∂D.pathLaw) = ∑ i, ∑ j, D.pi i * D.P i j * U i j :=
  D.factor_edge_integral D.pathLaw id measurable_id (Measure.map_id) U

/-- The same edge integral holds for the actual subtype law. -/
theorem subshift_edge_integral (E : I → I → Prop)
    (hforbid : ∀ i j, ¬ E i j → D.P i j = 0) (U : I → I → ℝ) :
    (∫ x : SFT E, U (x.val 0) (x.val 1) ∂D.subshiftLaw E) =
      ∑ i, ∑ j, D.pi i * D.P i j * U i j :=
  D.factor_edge_integral (D.subshiftLaw E) Subtype.val measurable_subtype_coe
    (D.map_subshiftLaw E hforbid) U

end Data
end Foundations.Entropy.Markov

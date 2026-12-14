/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Suspension.Occupation
import Mathlib.MeasureTheory.Integral.Prod

/-! Literal half-open product-strip measure, its exact normalized orbit
formula, and equality with a measure satisfying that formula. -/
set_option autoImplicit false
noncomputable section
open MeasureTheory Set
open scoped ENNReal
namespace Foundations.Entropy.Suspension

variable {X Y : Type*} [MetricSpace X] [CompactSpace X]
    [MeasurableSpace X] [BorelSpace X]

def strip (τ : C(X, ℝ)) : Set (X × ℝ) := {p | 0 ≤ p.2 ∧ p.2 < τ p.1}

theorem strip_measurable (τ : C(X, ℝ)) : MeasurableSet (strip τ) :=
  (measurableSet_le measurable_const measurable_snd).inter
    (measurableSet_lt measurable_snd (τ.continuous.measurable.comp measurable_fst))

def stripMeasure (μ : Measure X) (τ : C(X, ℝ)) : Measure (X × ℝ) :=
  (μ.prod volume).restrict (strip τ)

theorem strip_mass (μ : Measure X) [IsFiniteMeasure μ] (τ : C(X, ℝ))
    (hτ : ∀ x, 0 ≤ τ x) : stripMeasure μ τ univ = ENNReal.ofReal (∫ x, τ x ∂μ) := by
  rw [stripMeasure, Measure.restrict_apply_univ, Measure.prod_apply (strip_measurable τ)]
  change (∫⁻ x, volume (Ico 0 (τ x)) ∂μ) = _
  simp_rw [Real.volume_Ico, sub_zero]
  exact (ofReal_integral_eq_lintegral_ofReal
    (Lift.continuousTest_integrable μ τ) (ae_of_all _ hτ)).symm

theorem strip_finite (μ : Measure X) [IsFiniteMeasure μ] (τ : C(X, ℝ))
    (hτ : ∀ x, 0 ≤ τ x) : IsFiniteMeasure (stripMeasure μ τ) := by
  constructor
  rw [strip_mass μ τ hτ]
  exact ENNReal.ofReal_lt_top

def normalizedStrip (μ : Measure X) (τ : C(X, ℝ)) : Measure (X × ℝ) :=
  (ENNReal.ofReal (∫ x, τ x ∂μ))⁻¹ • stripMeasure μ τ

theorem normalizedStrip_probability (μ : Measure X) [IsFiniteMeasure μ] (τ : C(X, ℝ))
    (hτ : ∀ x, 0 ≤ τ x) (hM : 0 < ∫ x, τ x ∂μ) :
    IsProbabilityMeasure (normalizedStrip μ τ) := by
  constructor
  rw [normalizedStrip, Measure.smul_apply, strip_mass μ τ hτ, smul_eq_mul]
  exact ENNReal.inv_mul_cancel (ENNReal.ofReal_pos.mpr hM).ne' ENNReal.ofReal_ne_top

variable [MetricSpace Y] [CompactSpace Y] [MeasurableSpace Y] [BorelSpace Y]

theorem strip_test_integrable (μ : Measure X) [IsFiniteMeasure μ] (τ : C(X, ℝ))
    (hτ : ∀ x, 0 ≤ τ x) (F : C(X × ℝ, Y)) (g : C(Y, ℝ)) :
    Integrable (fun p => g (F p)) (stripMeasure μ τ) := by
  letI := strip_finite μ τ hτ
  exact (integrable_const ‖g‖).mono'
    (g.continuous.comp F.continuous).aestronglyMeasurable
    (ae_of_all _ (fun p => g.norm_coe_le_norm (F p)))

theorem strip_fiber_integral (τ : C(X, ℝ)) (hτ : ∀ x, 0 ≤ τ x)
    (F : C(X × ℝ, Y)) (g : C(Y, ℝ)) (x : X) :
    (∫ s : ℝ, (strip τ).indicator (fun p => g (F p)) (x, s)) =
      ∫ s in 0..τ x, g (F (x,s)) := by
  have heq : (fun s => (strip τ).indicator (fun p => g (F p)) (x,s)) =
      (Ico 0 (τ x)).indicator (fun s => g (F (x,s))) := by
    funext s
    rfl
  rw [heq, integral_indicator measurableSet_Ico, integral_Ico_eq_integral_Ioc,
    intervalIntegral.integral_of_le (hτ x)]

theorem strip_test_formula (μ : Measure X) [IsFiniteMeasure μ] (τ : C(X, ℝ))
    (hτ : ∀ x, 0 ≤ τ x) (F : C(X × ℝ, Y)) (g : C(Y, ℝ)) :
    (∫ p, g (F p) ∂stripMeasure μ τ) =
      ∫ x, (∫ s in 0..τ x, g (F (x,s))) ∂μ := by
  have hH : Integrable ((strip τ).indicator (fun p => g (F p))) (μ.prod volume) :=
    (integrable_indicator_iff (strip_measurable τ)).mpr (strip_test_integrable μ τ hτ F g)
  change (∫ p in strip τ, g (F p) ∂μ.prod volume) = _
  rw [← integral_indicator (strip_measurable τ), integral_prod _ hH]
  apply integral_congr_ae
  exact ae_of_all _ (strip_fiber_integral τ hτ F g)

theorem normalizedStrip_map_test (μ : Measure X) [IsFiniteMeasure μ] (τ : C(X, ℝ))
    (hτ : ∀ x, 0 ≤ τ x) (hM : 0 < ∫ x, τ x ∂μ)
    (F : C(X × ℝ, Y)) (g : C(Y, ℝ)) :
    (∫ y, g y ∂(normalizedStrip μ τ).map F) =
      (∫ x, (∫ s in 0..τ x, g (F (x,s))) ∂μ) / (∫ x, τ x ∂μ) := by
  rw [integral_map F.continuous.measurable.aemeasurable g.continuous.aestronglyMeasurable,
    normalizedStrip, integral_smul_measure, ENNReal.toReal_inv,
    ENNReal.toReal_ofReal hM.le, strip_test_formula μ τ hτ F g]
  simp only [smul_eq_mul, div_eq_mul_inv, mul_comm]

/-- Exact equality with the literal normalized half-open product-strip
pushforward; no nonatomicity of the base measure is assumed. -/
theorem eq_normalizedStrip_map (μ : Measure X) [IsFiniteMeasure μ] (τ : C(X, ℝ))
    (hτ : ∀ x, 0 ≤ τ x) (hM : 0 < ∫ x, τ x ∂μ) (F : C(X × ℝ, Y))
    (σ : Measure Y) [IsFiniteMeasure σ]
    (hσ : ∀ g : C(Y, ℝ), (∫ y, g y ∂σ) =
      (∫ x, (∫ s in 0..τ x, g (F (x,s))) ∂μ) / (∫ x, τ x ∂μ)) :
    σ = (normalizedStrip μ τ).map F := by
  letI := normalizedStrip_probability μ τ hτ hM
  have hmap : IsProbabilityMeasure ((normalizedStrip μ τ).map F) :=
    Measure.isProbabilityMeasure_map F.continuous.measurable.aemeasurable
  letI := hmap
  have heq : (⟨σ, inferInstance⟩ : FiniteMeasure Y) =
      ⟨(normalizedStrip μ τ).map F, inferInstance⟩ := by
    apply FiniteMeasure.ext_of_forall_integral_eq
    intro g
    exact (hσ g.toContinuousMap).trans (normalizedStrip_map_test μ τ hτ hM F g.toContinuousMap).symm
  exact congrArg FiniteMeasure.toMeasure heq

end Foundations.Entropy.Suspension

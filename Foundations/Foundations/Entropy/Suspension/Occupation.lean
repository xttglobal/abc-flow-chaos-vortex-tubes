/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Lift.ProbabilityMeasure
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Dynamics.Flow
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic

/-! Oriented orbit-occupation cancellation, including negative translation
 times. This is a helper toward the normalized suspension measure. -/
set_option autoImplicit false
noncomputable section
open MeasureTheory Set CompactlySupported
namespace Foundations.Entropy.Suspension

theorem integral_shift_defect (f : ℝ → ℝ) (hf : Continuous f) (a t : ℝ) :
    (∫ s in 0..a, f (t+s)) - (∫ s in 0..a, f s) =
      (∫ s in 0..t, f (a+s)) - (∫ s in 0..t, f s) := by
  rw [intervalIntegral.integral_comp_add_left, intervalIntegral.integral_comp_add_left]
  simp only [add_zero]
  have h1 := intervalIntegral.integral_add_adjacent_intervals
    (hf.intervalIntegrable (μ := volume) 0 t) (hf.intervalIntegrable (μ := volume) t (t+a))
  have h2 := intervalIntegral.integral_add_adjacent_intervals
    (hf.intervalIntegrable (μ := volume) 0 a) (hf.intervalIntegrable (μ := volume) a (a+t))
  rw [add_comm a t] at h2 ⊢
  linarith

/-- The boundary defect is a coboundary of the actual return map, provided
its return equation is supplied. No sign restriction on the translation time. -/
theorem orbitOccupation_defect {X Y : Type*} [TopologicalSpace Y]
    (F : Flow ℝ Y) (i : X → Y) (P : X → X) (τ : X → ℝ)
    (hreturn : ∀ x, F (τ x) (i x) = i (P x)) (g : C(Y, ℝ)) (x : X) (t : ℝ) :
    (∫ s in 0..τ x, g (F t (F s (i x)))) -
      (∫ s in 0..τ x, g (F s (i x))) =
    (∫ s in 0..t, g (F s (i (P x)))) -
      (∫ s in 0..t, g (F s (i x))) := by
  have hf : Continuous (fun s => g (F s (i x))) :=
    g.continuous.comp (F.continuous continuous_id continuous_const)
  have hseam (s : ℝ) : F (τ x+s) (i x) = F s (i (P x)) := by
    rw [add_comm, F.map_add, hreturn]
  have h := integral_shift_defect (fun s => g (F s (i x))) hf (τ x) t
  simpa only [hseam, ← Flow.map_add] using h


variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [FirstCountableTopology X] [LocallyCompactSpace X]

theorem orbitIntegral_continuous (F : Flow ℝ Y) (i : C(X, Y)) (τ : C(X, ℝ))
    (g : C(Y, ℝ)) : Continuous (fun x => ∫ t in 0..τ x, g (F t (i x))) := by
  have hj : Continuous (fun p : X × ℝ => g (F (p.2 * τ p.1) (i p.1))) := by
    exact g.continuous.comp (F.continuous
      (continuous_snd.mul (τ.continuous.comp continuous_fst))
      (i.continuous.comp continuous_fst))
  have hc : Continuous (fun x => ∫ u in Icc (0 : ℝ) 1, g (F (u * τ x) (i x))) :=
    continuous_parametric_integral_of_continuous hj isCompact_Icc
  have hi : Continuous (fun x => ∫ u in (0 : ℝ)..1, g (F (u * τ x) (i x))) := by
    simpa only [intervalIntegral.integral_of_le (by norm_num : (0 : ℝ) ≤ 1),
      integral_Icc_eq_integral_Ioc] using hc
  have heq : (fun x => τ x * ∫ u in (0 : ℝ)..1, g (F (u * τ x) (i x))) =
      (fun x => ∫ t in 0..τ x, g (F t (i x))) := by
    funext x
    simpa only [smul_eq_mul, zero_mul, one_mul] using
      (intervalIntegral.smul_integral_comp_mul_right (fun t => g (F t (i x)))
        (a := 0) (b := 1) (τ x))
  rw [← heq]
  exact τ.continuous.mul hi

/-- Actual orbit integration, as a linear map into continuous functions on
 the section. The roof may have either sign in this linearity statement. -/
def orbitIntegral (F : Flow ℝ Y) (i : C(X, Y)) (τ : C(X, ℝ)) :
    C(Y, ℝ) →ₗ[ℝ] C(X, ℝ) where
  toFun g := ⟨fun x => ∫ t in 0..τ x, g (F t (i x)), orbitIntegral_continuous F i τ g⟩
  map_add' g h := by
    ext x
    exact intervalIntegral.integral_add
      ((g.continuous.comp (F.continuous continuous_id continuous_const)).intervalIntegrable _ _)
      ((h.continuous.comp (F.continuous continuous_id continuous_const)).intervalIntegrable _ _)
  map_smul' c g := by
    ext x
    exact intervalIntegral.integral_smul c (fun t => g (F t (i x)))

variable [CompactSpace X] [MeasurableSpace X] [BorelSpace X]

def occupationFunctional (F : Flow ℝ Y) (i : C(X, Y)) (τ : C(X, ℝ))
    (μ : Measure X) [IsFiniteMeasure μ] : C(Y, ℝ) →ₗ[ℝ] ℝ :=
  (∫ x, τ x ∂μ)⁻¹ • (Lift.continuousIntegral μ).comp (orbitIntegral F i τ)

theorem occupationFunctional_apply (F : Flow ℝ Y) (i : C(X, Y)) (τ : C(X, ℝ))
    (μ : Measure X) [IsFiniteMeasure μ] (g : C(Y, ℝ)) :
    occupationFunctional F i τ μ g =
      (∫ x, (∫ t in 0..τ x, g (F t (i x))) ∂μ) / (∫ x, τ x ∂μ) := by
  simp only [occupationFunctional, LinearMap.smul_apply, LinearMap.comp_apply,
    Lift.continuousIntegral, orbitIntegral, smul_eq_mul, div_eq_mul_inv, mul_comm]
  rfl

theorem occupationFunctional_nonneg (F : Flow ℝ Y) (i : C(X, Y)) (τ : C(X, ℝ))
    (μ : Measure X) [IsFiniteMeasure μ] (hτ : ∀ x, 0 ≤ τ x)
    (g : C(Y, ℝ)) (hg : 0 ≤ g) : 0 ≤ occupationFunctional F i τ μ g := by
  rw [occupationFunctional_apply]
  apply div_nonneg
  · exact integral_nonneg (fun x => intervalIntegral.integral_nonneg_of_forall
      (hτ x) (fun t => hg (F t (i x))))
  · exact integral_nonneg hτ

theorem occupationFunctional_one (F : Flow ℝ Y) (i : C(X, Y)) (τ : C(X, ℝ))
    (μ : Measure X) [IsFiniteMeasure μ] (hmean : 0 < ∫ x, τ x ∂μ) :
    occupationFunctional F i τ μ (ContinuousMap.const Y 1) = 1 := by
  rw [occupationFunctional_apply]
  simpa only [ContinuousMap.const_apply, intervalIntegral.integral_const,
    sub_zero, smul_eq_mul, mul_one] using div_self hmean.ne'

variable [CompactSpace Y] [T2Space Y] [MeasurableSpace Y] [BorelSpace Y]
    [HasOuterApproxClosed Y]

/-- An actual probability realizing the normalized orbit-occupation formula
for every continuous test on the compact flow space. -/
theorem exists_occupation_probability (F : Flow ℝ Y) (i : C(X, Y)) (τ : C(X, ℝ))
    (μ : Measure X) [IsFiniteMeasure μ] (hτ : ∀ x, 0 ≤ τ x)
    (hmean : 0 < ∫ x, τ x ∂μ) :
    ∃ σ : Measure Y, IsProbabilityMeasure σ ∧
      ∀ g : C(Y, ℝ), (∫ y, g y ∂σ) =
        (∫ x, (∫ t in 0..τ x, g (F t (i x))) ∂μ) / (∫ x, τ x ∂μ) := by
  let ℓ := occupationFunctional F i τ μ
  let Λ : C_c(Y, ℝ) →ₚ[ℝ] ℝ :=
    { toFun f := ℓ f.toContinuousMap
      map_add' f g := ℓ.map_add _ _
      map_smul' c f := ℓ.map_smul c _
      monotone' f g hfg := by
        have hp := occupationFunctional_nonneg F i τ μ hτ
          (g.toContinuousMap - f.toContinuousMap) (fun y => sub_nonneg.mpr (hfg y))
        change 0 ≤ ℓ (g.toContinuousMap - f.toContinuousMap) at hp
        rw [map_sub] at hp
        exact sub_nonneg.mp hp }
  let σ := RealRMK.rieszMeasure Λ
  have htest (g : C(Y, ℝ)) : (∫ y, g y ∂σ) = ℓ g := by
    exact RealRMK.integral_rieszMeasure Λ (CompactlySupportedContinuousMap.continuousMapEquiv g)
  have hprob : IsProbabilityMeasure σ := by
    apply isProbabilityMeasure_iff_real.mpr
    have h := (htest (ContinuousMap.const Y 1)).trans (occupationFunctional_one F i τ μ hmean)
    simpa only [ContinuousMap.const_apply, integral_const, smul_eq_mul, mul_one] using h
  exact ⟨σ, hprob, fun g => (htest g).trans (occupationFunctional_apply F i τ μ g)⟩


/-- Translating any continuous observable leaves its normalized occupation
functional unchanged, for every real time. The return seam is explicit. -/
theorem occupationFunctional_invariant (F : Flow ℝ Y) (i : C(X, Y)) (τ : C(X, ℝ))
    (μ : Measure X) [IsFiniteMeasure μ] (P : X ≃ₜ X)
    (hpres : MeasurePreserving P μ μ) (hreturn : ∀ x, F (τ x) (i x) = i (P x))
    (g : C(Y, ℝ)) (t : ℝ) :
    occupationFunctional F i τ μ (g.comp ⟨F t, F.continuous_toFun t⟩) =
      occupationFunctional F i τ μ g := by
  let a := orbitIntegral F i τ (g.comp ⟨F t, F.continuous_toFun t⟩)
  let b := orbitIntegral F i τ g
  let k := orbitIntegral F i (ContinuousMap.const X t) g
  have ha := Lift.continuousTest_integrable μ a
  have hb := Lift.continuousTest_integrable μ b
  have hk := Lift.continuousTest_integrable μ k
  have hkP := Lift.continuousTest_integrable μ (k.comp ⟨P, P.continuous⟩)
  have hpoint (x : X) : a x - b x = k (P x) - k x :=
    orbitOccupation_defect F i P τ hreturn g x t
  have hz : (∫ x, a x ∂μ) - (∫ x, b x ∂μ) = 0 := by
    rw [← integral_sub ha hb]
    calc
      (∫ x, a x - b x ∂μ) = ∫ x, k (P x) - k x ∂μ :=
        integral_congr_ae (ae_of_all _ hpoint)
      _ = (∫ x, k (P x) ∂μ) - (∫ x, k x ∂μ) := integral_sub hkP hk
      _ = 0 := by rw [hpres.integral_comp P.measurableEmbedding]; exact sub_self _
  rw [occupationFunctional_apply, occupationFunctional_apply]
  exact congrArg (fun v : ℝ => v / (∫ x, τ x ∂μ)) (sub_eq_zero.mp hz)

/-- One actual probability realizes the normalized occupation formula and
is preserved by every real flow time. This is not an entropy theorem. -/
theorem exists_invariant_occupation_probability
    (F : Flow ℝ Y) (i : C(X, Y)) (τ : C(X, ℝ))
    (μ : Measure X) [IsFiniteMeasure μ] (hτ : ∀ x, 0 ≤ τ x)
    (hmean : 0 < ∫ x, τ x ∂μ) (P : X ≃ₜ X)
    (hpres : MeasurePreserving P μ μ) (hreturn : ∀ x, F (τ x) (i x) = i (P x)) :
    ∃ σ : Measure Y, IsProbabilityMeasure σ ∧
      (∀ t : ℝ, MeasurePreserving (F t) σ σ) ∧
      ∀ g : C(Y, ℝ), (∫ y, g y ∂σ) =
        (∫ x, (∫ t in 0..τ x, g (F t (i x))) ∂μ) / (∫ x, τ x ∂μ) := by
  obtain ⟨σ, hprob, htest⟩ := exists_occupation_probability F i τ μ hτ hmean
  letI := hprob
  have hfun (g : C(Y, ℝ)) : (∫ y, g y ∂σ) = occupationFunctional F i τ μ g :=
    (htest g).trans (occupationFunctional_apply F i τ μ g).symm
  refine ⟨σ, hprob, ?_, htest⟩
  intro t
  have hmap : σ.map (F t) = σ := by
    have heq : (⟨σ.map (F t), inferInstance⟩ : FiniteMeasure Y) = ⟨σ, inferInstance⟩ := by
      apply FiniteMeasure.ext_of_forall_integral_eq
      intro g
      change (∫ y, g y ∂σ.map (F t)) = ∫ y, g y ∂σ
      rw [integral_map (F.continuous_toFun t).measurable.aemeasurable
        g.continuous.aestronglyMeasurable]
      change (∫ y, (g.toContinuousMap.comp ⟨F t, F.continuous_toFun t⟩) y ∂σ) =
        ∫ y, g.toContinuousMap y ∂σ
      rw [hfun, hfun]
      exact occupationFunctional_invariant F i τ μ P hpres hreturn g.toContinuousMap t
    exact congrArg FiniteMeasure.toMeasure heq
  exact ⟨(F.continuous_toFun t).measurable, hmap⟩

end Foundations.Entropy.Suspension

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Convex.Cone.Extension
import Mathlib.MeasureTheory.Integral.RieszMarkovKakutani.Real
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.Function.LocallyIntegrable
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.ContinuousMap.Ordered

/-! Positive extension of integration across a continuous surjection between
compact spaces, followed by an actual finite/probability measure lift.
No invariant or ergodic lift is asserted by this module. -/
set_option autoImplicit false
noncomputable section
open MeasureTheory Set CompactlySupported
namespace Foundations.Entropy.Lift

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The pointwise nonnegative cone, constructed without extra order-module
instances for the continuous-function space. -/
def continuousPositiveCone : PointedCone ℝ C(X, ℝ) where
  carrier := {f | ∀ x, 0 ≤ f x}
  zero_mem' := fun _ => le_rfl
  add_mem' hf hg x := add_nonneg (hf x) (hg x)
  smul_mem' c _f hf x := mul_nonneg c.property (hf x)

/-- Composition on the given continuous functions, as a real linear map. -/
def continuousPullback (h : C(X, Y)) : C(Y, ℝ) →ₗ[ℝ] C(X, ℝ) where
  toFun f := f.comp h
  map_add' f g := by ext; rfl
  map_smul' c f := by ext; rfl

theorem continuousPullback_injective (h : C(X, Y)) (hs : Function.Surjective h) :
    Function.Injective (continuousPullback h) := by
  intro f g he
  ext y
  obtain ⟨x, rfl⟩ := hs y
  exact congrArg (fun q : C(X, ℝ) => q x) he

variable [CompactSpace X] [CompactSpace Y] [MeasurableSpace Y] [BorelSpace Y]

theorem continuousTest_integrable (ν : Measure Y) [IsFiniteMeasure ν] (f : C(Y, ℝ)) :
    Integrable f ν :=
  f.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace f)

/-- Integration is linear on the entire continuous-function space here. -/
def continuousIntegral (ν : Measure Y) [IsFiniteMeasure ν] : C(Y, ℝ) →ₗ[ℝ] ℝ where
  toFun f := ∫ y, f y ∂ν
  map_add' f g := integral_add (continuousTest_integrable ν f) (continuousTest_integrable ν g)
  map_smul' c f := integral_smul c f

/-- A positive linear functional on the source continuous functions that
extends integration against the given finite target measure. -/
theorem exists_positive_integral_extension (h : C(X, Y)) (hs : Function.Surjective h)
    (ν : Measure Y) [IsFiniteMeasure ν] :
    ∃ ℓ : C(X, ℝ) →ₗ[ℝ] ℝ,
      (∀ f : C(X, ℝ), 0 ≤ f → 0 ≤ ℓ f) ∧
      ∀ g : C(Y, ℝ), ℓ (g.comp h) = ∫ y, g y ∂ν := by
  let b := continuousPullback h
  have hb : Function.Injective b := continuousPullback_injective h hs
  let e : C(Y, ℝ) ≃ₗ[ℝ] LinearMap.range b := LinearEquiv.ofInjective b hb
  let p : C(X, ℝ) →ₗ.[ℝ] ℝ :=
    ⟨LinearMap.range b, (continuousIntegral ν).comp e.symm.toLinearMap⟩
  have hrestore (v : LinearMap.range b) : b (e.symm v) = v.val := by
    exact congrArg Subtype.val (e.apply_symm_apply v)
  have hp : ∀ v : p.domain, (v : C(X, ℝ)) ∈ continuousPositiveCone (X := X) →
      0 ≤ p v := by
    intro v hv
    apply integral_nonneg
    intro y
    obtain ⟨x, rfl⟩ := hs y
    have he := congrArg (fun q : C(X, ℝ) => q x) (hrestore v)
    change (e.symm v) (h x) = v.val x at he
    change 0 ≤ (e.symm v) (h x)
    rw [he]
    exact hv x
  have hd : ∀ v : C(X, ℝ), ∃ w : p.domain,
      (w : C(X, ℝ)) + v ∈ continuousPositiveCone (X := X) := by
    intro v
    refine ⟨⟨ContinuousMap.const X ‖v‖, ?_⟩, ?_⟩
    · exact ⟨ContinuousMap.const Y ‖v‖, rfl⟩
    · change ∀ x, 0 ≤ ‖v‖ + v x
      intro x
      linarith [v.neg_norm_le_apply x]
  obtain ⟨ℓ, hext, hpos⟩ := riesz_extension (continuousPositiveCone (X := X)) p hp hd
  refine ⟨ℓ, fun f hf => hpos f hf, ?_⟩
  intro g
  have he := hext (e g)
  change ℓ (g.comp h) = continuousIntegral ν (e.symm (e g)) at he
  simpa [continuousIntegral] using he


variable [T2Space X] [MeasurableSpace X] [BorelSpace X]
    [HasOuterApproxClosed Y]

/-- Every finite Borel measure on the target of a continuous surjection
between these compact spaces is the actual pushforward of a finite measure. -/
theorem exists_finite_measure_lift (h : C(X, Y)) (hs : Function.Surjective h)
    (ν : Measure Y) [IsFiniteMeasure ν] :
    ∃ μ : Measure X, IsFiniteMeasure μ ∧ μ.map h = ν := by
  obtain ⟨ℓ, hpos, hext⟩ := exists_positive_integral_extension h hs ν
  let Λ : C_c(X, ℝ) →ₚ[ℝ] ℝ :=
    { toFun f := ℓ f.toContinuousMap
      map_add' f g := ℓ.map_add _ _
      map_smul' c f := ℓ.map_smul c _
      monotone' f g hfg := by
        have hp := hpos (g.toContinuousMap - f.toContinuousMap)
          (fun x => sub_nonneg.mpr (hfg x))
        rw [map_sub] at hp
        exact sub_nonneg.mp hp }
  let μ := RealRMK.rieszMeasure Λ
  have hm : IsFiniteMeasure μ := inferInstance
  refine ⟨μ, hm, ?_⟩
  have htest (f : C(Y, ℝ)) : (∫ y, f y ∂(μ.map h)) = ∫ y, f y ∂ν := by
    rw [integral_map h.continuous.measurable.aemeasurable
      f.continuous.aestronglyMeasurable]
    let g : C_c(X, ℝ) := CompactlySupportedContinuousMap.continuousMapEquiv (f.comp h)
    have hr := RealRMK.integral_rieszMeasure Λ g
    change (∫ x, f (h x) ∂μ) = ℓ (f.comp h) at hr
    exact hr.trans (hext f)
  have heq : (⟨μ.map h, inferInstance⟩ : FiniteMeasure Y) = ⟨ν, inferInstance⟩ := by
    apply FiniteMeasure.ext_of_forall_integral_eq
    intro f
    exact htest f.toContinuousMap
  exact congrArg (fun m : FiniteMeasure Y => (m : Measure Y)) heq

/-- A probability lift through the specified continuous surjection, with
its exact underlying Measure.map identity. No measurable selector is assumed. -/
theorem exists_probability_measure_lift (h : C(X, Y)) (hs : Function.Surjective h)
    (ν : Measure Y) [IsProbabilityMeasure ν] :
    ∃ μ : Measure X, IsProbabilityMeasure μ ∧ μ.map h = ν := by
  obtain ⟨μ, hμ, hpush⟩ := exists_finite_measure_lift h hs ν
  have hprob : IsProbabilityMeasure (μ.map h) := hpush.symm ▸ inferInstance
  letI := hprob
  exact ⟨μ, Measure.isProbabilityMeasure_of_map h,
    hpush⟩

end Foundations.Entropy.Lift

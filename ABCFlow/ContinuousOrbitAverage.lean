/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.DenseLinearAverages
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.MeasureTheory.Integral.BoundedContinuousFunction
import Mathlib.Topology.ContinuousMap.Algebra

/-! Scalar time-average functionals along a continuous path. Their norm
bound holds for every real endpoint, including zero and negative times. -/
set_option autoImplicit false
noncomputable section
open Set Filter MeasureTheory
open scoped Topology
namespace ABCFlow
variable {X : Type*} [TopologicalSpace X] [CompactSpace X]

def pathAverage (p : ℝ → X) (t : ℝ) (f : C(X,ℂ)) : ℂ :=
  t⁻¹ • ∫ s in (0:ℝ)..t, f (p s)

theorem pathAverage_norm_le (p : ℝ → X) (t : ℝ) (f : C(X,ℂ)) :
    ‖pathAverage p t f‖ ≤ ‖f‖ := by
  by_cases ht : t=0
  · simp [pathAverage,ht]
  have hb : ‖∫ s in (0:ℝ)..t, f (p s)‖ ≤ ‖f‖*|t| := by
    simpa only [sub_zero] using intervalIntegral.norm_integral_le_of_norm_le_const
      (a:=0) (b:=t) (fun s _ => f.norm_coe_le_norm (p s))
  rw [pathAverage,norm_smul,norm_inv,Real.norm_eq_abs]
  calc
    |t|⁻¹ * ‖∫ s in (0:ℝ)..t, f (p s)‖ ≤ |t|⁻¹*(‖f‖*|t|) :=
      mul_le_mul_of_nonneg_left hb (inv_nonneg.mpr (abs_nonneg t))
    _ = ‖f‖ := by rw [mul_left_comm,inv_mul_cancel₀ (abs_ne_zero.mpr ht),mul_one]

def pathAverageCLM (p : ℝ → X) (hp : Continuous p) (t : ℝ) : C(X,ℂ) →L[ℂ] ℂ :=
  ({ toFun := pathAverage p t
     map_add' := by
       intro f g
       have hf : IntervalIntegrable (fun s => f (p s)) volume 0 t :=
         (f.continuous.comp hp).intervalIntegrable 0 t
       have hg : IntervalIntegrable (fun s => g (p s)) volume 0 t :=
         (g.continuous.comp hp).intervalIntegrable 0 t
       simp only [pathAverage,ContinuousMap.add_apply]
       rw [intervalIntegral.integral_add hf hg,smul_add]
     map_smul' := by
       intro c f
       simp only [pathAverage,ContinuousMap.smul_apply,intervalIntegral.integral_smul,
         RingHom.id_apply]
       exact smul_comm _ _ _ } : C(X,ℂ) →ₗ[ℂ] ℂ).mkContinuous 1
    (fun f => by
      change ‖pathAverage p t f‖ ≤ (1:ℝ)*‖f‖
      simpa only [one_mul] using pathAverage_norm_le p t f)

theorem pathAverageCLM_apply (p : ℝ → X) (hp : Continuous p) (t : ℝ) (f : C(X,ℂ)) :
    pathAverageCLM p hp t f=t⁻¹ • ∫ s in (0:ℝ)..t, f (p s) := rfl

theorem pathAverageCLM_lipschitz (p : ℝ → X) (hp : Continuous p) (t : ℝ) :
    LipschitzWith 1 (pathAverageCLM p hp t) := by
  apply ContinuousLinearMap.lipschitzWith_of_opNorm_le
  apply ContinuousLinearMap.opNorm_le_bound _ (by norm_num)
  intro f
  change ‖pathAverage p t f‖ ≤ (1:ℝ)*‖f‖
  simpa only [one_mul] using pathAverage_norm_le p t f

variable [MeasurableSpace X] [OpensMeasurableSpace X]
variable (μ : Measure X) [IsProbabilityMeasure μ]

theorem continuous_observable_integrable (f : C(X,ℂ)) : Integrable f μ :=
  (ContinuousMap.equivBoundedOfCompact X ℂ f).integrable μ

omit [OpensMeasurableSpace X] in
theorem probability_mean_norm_le (f : C(X,ℂ)) : ‖∫ x, f x ∂μ‖ ≤ ‖f‖ := by
  simpa using MeasureTheory.norm_integral_le_of_norm_le_const
    (μ:=μ) (ae_of_all μ (fun x => f.norm_coe_le_norm x))

def probabilityMeanCLM : C(X,ℂ) →L[ℂ] ℂ :=
  ({ toFun := fun f => ∫ x, f x ∂μ
     map_add' := by
       intro f g
       exact integral_add (continuous_observable_integrable μ f)
         (continuous_observable_integrable μ g)
     map_smul' := by
       intro c f
       exact integral_smul c f } : C(X,ℂ) →ₗ[ℂ] ℂ).mkContinuous 1
    (fun f => by
      change ‖∫ x, f x ∂μ‖ ≤ (1:ℝ)*‖f‖
      simpa only [one_mul] using probability_mean_norm_le μ f)

theorem probabilityMeanCLM_apply (f : C(X,ℂ)) : probabilityMeanCLM μ f=∫ x, f x ∂μ := rfl

theorem path_average_of_dense_span (p : ℝ → X) (hp : Continuous p) (S : Set C(X,ℂ))
    (hS : (Submodule.span ℂ S).topologicalClosure=⊤)
    (hgen : ∀ f ∈ S, Tendsto (fun t => pathAverage p t f) atTop (𝓝 (∫ x, f x ∂μ)))
    (f : C(X,ℂ)) :
    Tendsto (fun t => pathAverage p t f) atTop (𝓝 (∫ x, f x ∂μ)) :=
  tendsto_linear_averages_of_dense_span (pathAverageCLM p hp) (probabilityMeanCLM μ)
    atTop (pathAverageCLM_lipschitz p hp) S hS hgen f

end ABCFlow


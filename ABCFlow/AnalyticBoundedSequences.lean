/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Topology.ContinuousMap.Bounded.Normed
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Tactic

/-! A pointwise analytic germ induces a genuinely analytic germ on bounded
sequences. The construction lifts its convergent multilinear series with no
increase in coefficient norms. The resulting germ agrees coordinatewise with
the original function on a uniform ball, and its derivative is pointwise the
original derivative. No analyticity of a sequence-space lift is assumed. -/
set_option autoImplicit false
noncomputable section
open scoped BoundedContinuousFunction ENNReal
namespace ABCFlow.AnalyticBoundedSequences

variable {𝕜 E F : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  [NormedAddCommGroup F] [NormedSpace 𝕜 F]

abbrev Seq (E : Type*) [NormedAddCommGroup E] := ℕ →ᵇ E

private theorem eval_update {n : ℕ} (m : Fin n → Seq E) (i : Fin n)
    (a : Seq E) (k : ℕ) :
    (fun j => Function.update m i a j k) =
      Function.update (fun j => m j k) i (a k) := by
  classical
  funext j
  by_cases h : j = i <;> simp [h]

def pointwiseValue {n : ℕ} (p : ContinuousMultilinearMap 𝕜 (fun _ : Fin n => E) F)
    (m : Fin n → Seq E) : Seq F :=
  BoundedContinuousFunction.ofNormedAddCommGroupDiscrete
    (fun k => p (fun j => m j k)) (‖p‖ * ∏ j, ‖m j‖)
    (fun k => p.le_opNorm_mul_prod_of_le (fun j => (m j).norm_coe_le_norm k))

@[simp] theorem pointwiseValue_apply {n : ℕ}
    (p : ContinuousMultilinearMap 𝕜 (fun _ : Fin n => E) F)
    (m : Fin n → Seq E) (k : ℕ) :
    pointwiseValue p m k = p (fun j => m j k) := rfl

theorem pointwiseValue_norm {n : ℕ}
    (p : ContinuousMultilinearMap 𝕜 (fun _ : Fin n => E) F)
    (m : Fin n → Seq E) : ‖pointwiseValue p m‖ ≤ ‖p‖ * ∏ j, ‖m j‖ := by
  apply (BoundedContinuousFunction.norm_le (by positivity)).mpr
  intro k
  exact p.le_opNorm_mul_prod_of_le (fun j => (m j).norm_coe_le_norm k)

def pointwiseMultilinear {n : ℕ}
    (p : ContinuousMultilinearMap 𝕜 (fun _ : Fin n => E) F) :
    MultilinearMap 𝕜 (fun _ : Fin n => Seq E) (Seq F) where
  toFun := pointwiseValue p
  map_update_add' m i x y := by
    ext k
    simp only [pointwiseValue_apply, BoundedContinuousFunction.add_apply]
    have hu (a : Seq E) : (fun j => Function.update m i a j k) =
        Function.update (fun j => m j k) i (a k) := by
      funext j
      by_cases h : j = i <;> simp [h]
    rw [hu, hu, hu]
    exact p.map_update_add _ _ _ _
  map_update_smul' m i c x := by
    ext k
    simp only [pointwiseValue_apply, BoundedContinuousFunction.smul_apply]
    have hu (a : Seq E) : (fun j => Function.update m i a j k) =
        Function.update (fun j => m j k) i (a k) := by
      funext j
      by_cases h : j = i <;> simp [h]
    rw [hu, hu]
    exact p.map_update_smul _ _ _ _

def pointwiseCoefficient {n : ℕ}
    (p : ContinuousMultilinearMap 𝕜 (fun _ : Fin n => E) F) :
    ContinuousMultilinearMap 𝕜 (fun _ : Fin n => Seq E) (Seq F) :=
  (pointwiseMultilinear p).mkContinuous ‖p‖ (pointwiseValue_norm p)

@[simp] theorem pointwiseCoefficient_apply {n : ℕ}
    (p : ContinuousMultilinearMap 𝕜 (fun _ : Fin n => E) F)
    (m : Fin n → Seq E) (k : ℕ) :
    pointwiseCoefficient p m k = p (fun j => m j k) := rfl

theorem pointwiseCoefficient_norm {n : ℕ}
    (p : ContinuousMultilinearMap 𝕜 (fun _ : Fin n => E) F) :
    ‖pointwiseCoefficient p‖ ≤ ‖p‖ := by
  apply ContinuousMultilinearMap.opNorm_le_bound (norm_nonneg p)
  exact pointwiseValue_norm p

def pointwiseSeries (p : FormalMultilinearSeries 𝕜 E F) :
    FormalMultilinearSeries 𝕜 (Seq E) (Seq F) :=
  fun n => pointwiseCoefficient (p n)

theorem radius_le (p : FormalMultilinearSeries 𝕜 E F) :
    p.radius ≤ (pointwiseSeries p).radius :=
  FormalMultilinearSeries.radius_le_of_le (fun n => pointwiseCoefficient_norm (p n))

theorem eval_mem_eball {r : ℝ≥0∞} {x : Seq E}
    (hx : x ∈ Metric.eball 0 r) (k : ℕ) : x k ∈ Metric.eball 0 r := by
  have he : edist (x k) 0 ≤ edist x 0 := by
    simpa only [edist_dist, dist_zero_right] using
      ENNReal.ofReal_le_ofReal (x.norm_coe_le_norm k)
  exact he.trans_lt hx

variable [CompleteSpace F]

theorem liftedSeries_onBall {f : E → F} {p : FormalMultilinearSeries 𝕜 E F}
    {r : ℝ≥0∞} (hf : HasFPowerSeriesOnBall f p 0 r) :
    HasFPowerSeriesOnBall (pointwiseSeries p).sum (pointwiseSeries p) 0 r :=
  ⟨hf.r_le.trans (radius_le p), hf.r_pos, fun hy => by
    rw [zero_add]
    exact (pointwiseSeries p).hasSum
      (Metric.eball_subset_eball (hf.r_le.trans (radius_le p)) hy)⟩

theorem liftedSeries_eq {f : E → F} {p : FormalMultilinearSeries 𝕜 E F}
    {r : ℝ≥0∞} (hf : HasFPowerSeriesOnBall f p 0 r)
    {x : Seq E} (hx : x ∈ Metric.eball 0 r) (k : ℕ) :
    (pointwiseSeries p).sum x k = f (x k) := by
  have hs := (BoundedContinuousFunction.evalCLM 𝕜 k).hasSum
    ((liftedSeries_onBall hf).hasSum hx)
  have ht := hf.hasSum (eval_mem_eball hx k)
  simp only [zero_add] at hs ht
  exact hs.unique ht

theorem firstCoefficient_eq (p : FormalMultilinearSeries 𝕜 E F) :
    continuousMultilinearCurryFin1 𝕜 (Seq E) (Seq F) (pointwiseSeries p 1) =
      (continuousMultilinearCurryFin1 𝕜 E F (p 1)).compLeftContinuousBounded ℕ := by
  ext x k
  simp only [continuousMultilinearCurryFin1_apply,
    ContinuousLinearMap.compLeftContinuousBounded_apply, pointwiseSeries,
    pointwiseCoefficient_apply]
  congr 1

/-- Analyticity and the exact pointwise derivative of the sequence-space germ.
The common positive radius ensures the same original function at every index. -/
theorem exists_analytic_lift {f : E → F} (hf : AnalyticAt 𝕜 f 0) :
    ∃ (g : Seq E → Seq F) (r : ℝ≥0∞), 0 < r ∧ AnalyticAt 𝕜 g 0 ∧
      (∀ x ∈ Metric.eball (0 : Seq E) r, ∀ k, g x k = f (x k)) ∧
      HasFDerivAt g ((fderiv 𝕜 f 0).compLeftContinuousBounded ℕ) 0 := by
  rcases hf with ⟨p, r, hp⟩
  refine ⟨(pointwiseSeries p).sum, r, hp.r_pos,
    (liftedSeries_onBall hp).analyticAt, ?_, ?_⟩
  · exact fun x hx k => liftedSeries_eq hp hx k
  · have hd := (liftedSeries_onBall hp).hasFPowerSeriesAt.hasFDerivAt
    rw [firstCoefficient_eq] at hd
    rw [hp.hasFPowerSeriesAt.hasFDerivAt.fderiv]
    exact hd

end ABCFlow.AnalyticBoundedSequences

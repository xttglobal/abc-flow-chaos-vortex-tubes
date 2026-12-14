/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PhysicalLineBundles
import ABCFlow.PhysicalUnstableAllTime

/-! Uniform physical-time estimates from arbitrary points between returns,
and their intrinsic formulation using the continuous line projectors. The
return-frame premise and its full cone enclosure remain explicit.
-/
set_option autoImplicit false
set_option maxHeartbeats 600000
namespace ABCFlow.PhysicalReturnCocycle
noncomputable section
open Set CertifiedHyperbolicCocycle CertifiedPhysicalReturnDirections EntropyConstants

theorem torusDerivative_segment (x : Base) (s t : ℝ) (v : Space) :
    torusDerivative t (segmentPoint x s) (flowDerivative s (phase x) v) =
      flowDerivative (t + s) (phase x) v := by
  rw [segmentPoint, torusPhase, torusFlow_project, torusDerivative_project,
    ← ContinuousLinearMap.comp_apply, ← flowDerivative_add]

theorem torusDerivative_transported (L : Base → Space) (x : Base) (s t r : ℝ) :
    torusDerivative t (segmentPoint x s) (r • transported L (x, s)) =
      flowDerivative (t + s) (phase x) (r • L x) := by
  change torusDerivative t (segmentPoint x s) (r • flowDerivative s (phase x) (L x)) = _
  rw [← map_smul, torusDerivative_segment]

theorem stable_from_segment (F : ReturnFrame) :
    ∃ C : ℝ, 0 < C ∧ ∀ (x : Base) (s : ℝ), s ∈ Icc 0 (time x) →
      ∀ (t : ℝ), 0 ≤ t → ∀ r : ℝ,
      ‖torusDerivative t (segmentPoint x s) (r • transported F.stable (x, s))‖ ≤
        C * Real.exp (-(Real.log 2 / tauPlus) * t) * ‖r • transported F.stable (x, s)‖ := by
  obtain ⟨M, hM, hMb⟩ := short_inverse_derivative_bound
  obtain ⟨C, hC, hCb⟩ := stable_all_nonneg_time F
  refine ⟨C * M, mul_pos hC hM, ?_⟩
  intro x s hs t ht r
  have hD := hMb x s ⟨hs.1, hs.2.trans (time_bounds_certified x).2⟩
  have hn : ‖r • F.stable x‖ ≤ M * ‖r • transported F.stable (x, s)‖ := by
    have hi := inverse_derivative_cancel s (phase x) (r • F.stable x)
    rw [map_smul] at hi
    rw [← hi]
    exact (ContinuousLinearMap.le_opNorm _ _).trans
      (mul_le_mul_of_nonneg_right hD (norm_nonneg _))
  have he : Real.exp (-(Real.log 2 / tauPlus) * (t + s)) ≤
      Real.exp (-(Real.log 2 / tauPlus) * t) :=
    Real.exp_le_exp.mpr (by nlinarith [mul_nonneg physical_stable_rate_pos.le hs.1])
  rw [torusDerivative_transported]
  calc
    ‖flowDerivative (t + s) (phase x) (r • F.stable x)‖ ≤
        C * Real.exp (-(Real.log 2 / tauPlus) * (t + s)) * ‖r • F.stable x‖ :=
      hCb x (t + s) (add_nonneg ht hs.1) r
    _ ≤ C * Real.exp (-(Real.log 2 / tauPlus) * t) *
        (M * ‖r • transported F.stable (x, s)‖) := by gcongr
    _ = _ := by ring

theorem unstable_from_segment (F : ReturnFrame) :
    ∃ C : ℝ, 0 < C ∧ ∀ (x : Base) (s : ℝ), s ∈ Icc 0 (time x) →
      ∀ (t : ℝ), 0 ≤ t → ∀ r : ℝ,
      Real.exp ((Real.log 3 / tauPlus) * t) * ‖r • transported F.unstable (x, s)‖ ≤
        C * ‖torusDerivative t (segmentPoint x s) (r • transported F.unstable (x, s))‖ := by
  obtain ⟨M, hM, hMb⟩ := short_flight_derivative_bound
  obtain ⟨C, hC, hCb⟩ := unstable_all_nonneg_time F
  refine ⟨M * C, mul_pos hM hC, ?_⟩
  intro x s hs t ht r
  have hD := hMb x s ⟨hs.1, hs.2.trans (time_bounds_certified x).2⟩
  have hn : ‖r • transported F.unstable (x, s)‖ ≤ M * ‖r • F.unstable x‖ := by
    change ‖r • flowDerivative s (phase x) (F.unstable x)‖ ≤ _
    rw [← map_smul]
    exact (ContinuousLinearMap.le_opNorm _ _).trans
      (mul_le_mul_of_nonneg_right hD (norm_nonneg _))
  have he : Real.exp ((Real.log 3 / tauPlus) * t) ≤
      Real.exp ((Real.log 3 / tauPlus) * (t + s)) :=
    Real.exp_le_exp.mpr (by nlinarith [mul_nonneg physical_unstable_rate_pos.le hs.1])
  rw [torusDerivative_transported]
  calc
    Real.exp ((Real.log 3 / tauPlus) * t) * ‖r • transported F.unstable (x, s)‖ ≤
        Real.exp ((Real.log 3 / tauPlus) * (t + s)) * (M * ‖r • F.unstable x‖) := by gcongr
    _ = M * (Real.exp ((Real.log 3 / tauPlus) * (t + s)) * ‖r • F.unstable x‖) := by ring
    _ ≤ M * (C * ‖flowDerivative (t + s) (phase x) (r • F.unstable x)‖) :=
      mul_le_mul_of_nonneg_left (hCb x (t + s) (add_nonneg ht hs.1) r) hM.le
    _ = _ := by ring

theorem stable_projector_estimate (F : ReturnFrame) (P : segmentTube → LineProjector.Tensor)
    (hP : ∀ (x : Base) (s : ℝ) (hs : s ∈ Icc 0 (time x)),
      P ⟨segmentPoint x s, segmentPoint_mem_tube x hs⟩ =
        LineProjector.tensor (transported F.stable (x, s))) :
    ∃ C : ℝ, 0 < C ∧ ∀ (q : segmentTube) (t : ℝ), 0 ≤ t →
      ∀ w ∈ Set.range (LineProjector.applyTensor (P q)),
      ‖torusDerivative t q w‖ ≤ C * Real.exp (-(Real.log 2 / tauPlus) * t) * ‖w‖ := by
  obtain ⟨C, hC, hb⟩ := stable_from_segment F
  refine ⟨C, hC, ?_⟩
  rintro ⟨q, p, rfl⟩ t ht w hw
  have hs := parameterTime_bounds p
  have hw' : w ∈ Submodule.span ℝ {transported F.stable (p.1, parameterTime p)} := by
    change w ∈ (Submodule.span ℝ {transported F.stable (p.1, parameterTime p)} : Set Space)
    rw [← projector_range_at_segment F.stable F.stable_ne_zero P hP p.1 (parameterTime p) hs]
    exact hw
  obtain ⟨r, rfl⟩ := Submodule.mem_span_singleton.mp hw'
  exact hb p.1 (parameterTime p) hs t ht r

theorem unstable_projector_estimate (F : ReturnFrame) (P : segmentTube → LineProjector.Tensor)
    (hP : ∀ (x : Base) (s : ℝ) (hs : s ∈ Icc 0 (time x)),
      P ⟨segmentPoint x s, segmentPoint_mem_tube x hs⟩ =
        LineProjector.tensor (transported F.unstable (x, s))) :
    ∃ C : ℝ, 0 < C ∧ ∀ (q : segmentTube) (t : ℝ), 0 ≤ t →
      ∀ w ∈ Set.range (LineProjector.applyTensor (P q)),
      Real.exp ((Real.log 3 / tauPlus) * t) * ‖w‖ ≤ C * ‖torusDerivative t q w‖ := by
  obtain ⟨C, hC, hb⟩ := unstable_from_segment F
  refine ⟨C, hC, ?_⟩
  rintro ⟨q, p, rfl⟩ t ht w hw
  have hs := parameterTime_bounds p
  have hw' : w ∈ Submodule.span ℝ {transported F.unstable (p.1, parameterTime p)} := by
    change w ∈ (Submodule.span ℝ {transported F.unstable (p.1, parameterTime p)} : Set Space)
    rw [← projector_range_at_segment F.unstable F.unstable_ne_zero P hP p.1 (parameterTime p) hs]
    exact hw
  obtain ⟨r, rfl⟩ := Submodule.mem_span_singleton.mp hw'
  exact hb p.1 (parameterTime p) hs t ht r

end
end ABCFlow.PhysicalReturnCocycle

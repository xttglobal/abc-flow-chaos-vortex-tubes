/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.TransportedSecondVariationalChecker
import ABCFlow.TransportedThirdVariationalChecker

/-! Signed final-time pads for actual physical Hessian and cubic jets.
Order-zero transported Taylor bounds retain incoming H/K and all mixed terms.
No new integration or coefficient table is required. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.HigherVariationalTimePad
open JetChecker TimeTaylor

theorem second_error (x u v h : Space) {U V H : Box} {D : Interval}
    (hD : TrigInterval.magnitude D < 1/2) {δ : ℝ} (hδ : δ ∈ D)
    (hu : ∀ i, u i ∈ U i) (hv : ∀ i, v i ∈ V i) (hh : ∀ i, h i ∈ H i) (i : Fin 3) :
    |transportedSecondImage δ x u v h i - h i| ≤
      (TransportedSecondVariationalChecker.remainderRadius 0 U V H D : ℝ) := by
  have hD' : (TrigInterval.magnitude D : ℝ) < 1/2 := by
    have hh : (TrigInterval.magnitude D : ℝ) < ((1/2 : ℚ) : ℝ) := Rat.cast_lt.mpr hD
    norm_num at hh ⊢
    exact hh
  have he := (transportedSecondImage_error 0 x u v h i
    ((TrigInterval.abs_le_magnitude hδ).trans_lt hD')).trans
      (TransportedSecondVariationalChecker.remainder_le hD hδ hu hv hh 0)
  simpa only [Nat.zero_add, Finset.sum_range_one, pow_zero, one_mul,
    TimeJets.position_transported_second_zero] using he

theorem third_error (x u v w huv huw hvw k : Space) {U V W Huv Huw Hvw K : Box} {D : Interval}
    (hD : TrigInterval.magnitude D < 1/2) {δ : ℝ} (hδ : δ ∈ D)
    (hu : ∀ i, u i ∈ U i) (hv : ∀ i, v i ∈ V i) (hw : ∀ i, w i ∈ W i)
    (huv_mem : ∀ i, huv i ∈ Huv i) (huw_mem : ∀ i, huw i ∈ Huw i)
    (hvw_mem : ∀ i, hvw i ∈ Hvw i) (hk : ∀ i, k i ∈ K i) (i : Fin 3) :
    |transportedThirdImage δ x u v w huv huw hvw k i - k i| ≤
      (TransportedThirdVariationalChecker.remainderRadius 0 U V W Huv Huw Hvw K D : ℝ) := by
  have hD' : (TrigInterval.magnitude D : ℝ) < 1/2 := by
    have hh : (TrigInterval.magnitude D : ℝ) < ((1/2 : ℚ) : ℝ) := Rat.cast_lt.mpr hD
    norm_num at hh ⊢
    exact hh
  have he := (transportedThirdImage_error 0 x u v w huv huw hvw k i
    ((TrigInterval.abs_le_magnitude hδ).trans_lt hD')).trans
      (TransportedThirdVariationalChecker.remainder_le hD hδ hu hv hw huv_mem huw_mem hvw_mem hk 0)
  simpa only [Nat.zero_add, Finset.sum_range_one, pow_zero, one_mul,
    TimeJets.position_transported_third_zero] using he

theorem hessian_time_pad_mem (s : ℝ) (x u v : Space) {U V H : Box} {D : Interval}
    (hD : TrigInterval.magnitude D < 1/2) {δ : ℝ} (hδ : δ ∈ D)
    (hu : ∀ i, flowDerivative s x u i ∈ U i) (hv : ∀ i, flowDerivative s x v i ∈ V i)
    (hh : ∀ i, flowHessian s x u v i ∈ H i) (i : Fin 3) :
    flowHessian (s+δ) x u v i ∈
      (H i).pad (TransportedSecondVariationalChecker.remainderRadius 0 U V H D) := by
  have he := second_error (coverFlow s x) (flowDerivative s x u) (flowDerivative s x v)
    (flowHessian s x u v) hD hδ hu hv hh i
  rw [transportedSecondImage_flow] at he
  simpa only [add_comm δ s] using RationalInterval.pad_mem (hh i) he

theorem third_time_pad_mem (s : ℝ) (x u v w : Space) {U V W Huv Huw Hvw K : Box} {D : Interval}
    (hD : TrigInterval.magnitude D < 1/2) {δ : ℝ} (hδ : δ ∈ D)
    (hu : ∀ i, flowDerivative s x u i ∈ U i) (hv : ∀ i, flowDerivative s x v i ∈ V i)
    (hw : ∀ i, flowDerivative s x w i ∈ W i)
    (huv_mem : ∀ i, flowHessian s x u v i ∈ Huv i)
    (huw_mem : ∀ i, flowHessian s x u w i ∈ Huw i)
    (hvw_mem : ∀ i, flowHessian s x v w i ∈ Hvw i)
    (hk : ∀ i, flowThirdDerivative s x u v w i ∈ K i) (i : Fin 3) :
    flowThirdDerivative (s+δ) x u v w i ∈
      (K i).pad (TransportedThirdVariationalChecker.remainderRadius 0 U V W Huv Huw Hvw K D) := by
  have he := third_error (coverFlow s x) (flowDerivative s x u) (flowDerivative s x v)
    (flowDerivative s x w) (flowHessian s x u v) (flowHessian s x u w) (flowHessian s x v w)
    (flowThirdDerivative s x u v w) hD hδ hu hv hw huv_mem huw_mem hvw_mem hk i
  rw [transportedThirdImage_flow] at he
  simpa only [add_comm δ s] using RationalInterval.pad_mem (hk i) he

end ABCFlow.HigherVariationalTimePad


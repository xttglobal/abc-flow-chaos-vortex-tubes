/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HigherVariationalTimePad
import ABCFlow.KAMCoreIIFrameTrace

/-! Project higher jets in their retained frame before adding signed-time error.
The leading term keeps its frame correlation; only the time difference uses a
world-coordinate bound. These are generic semantic statements, without finite
endpoint data or a concrete return-map membership claim. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.HigherJetFrameTimeProjection
open JetChecker KAMCoreIIFrameTrace TimeTaylor

theorem transported_second_mem (a x u v h : Space) {A U V C : Box}
    (ha : ∀ i, a i ∈ A i) (B : Fin 3 → RationalVector)
    (hh : FrameMem B C h) {D : RationalInterval}
    (hD : TrigInterval.magnitude D < 1/2) {δ : ℝ} (hδ : δ ∈ D)
    (hu : ∀ i, u i ∈ U i) (hv : ∀ i, v i ∈ V i) :
    dot a (transportedSecondImage δ x u v h) ∈
      (projection A B C).pad (coefficientMagnitude A *
        TransportedSecondVariationalChecker.remainderRadius 0 U V (frameBox B C) D) := by
  apply RationalInterval.pad_mem (projection_mem a ha B hh)
  apply dot_error_le a ha
  exact HigherVariationalTimePad.second_error x u v h hD hδ hu hv hh.world_mem

theorem transported_third_mem (a x u v w huv huw hvw k : Space)
    {A U V W Huv Huw Hvw C : Box}
    (ha : ∀ i, a i ∈ A i) (B : Fin 3 → RationalVector)
    (hk : FrameMem B C k) {D : RationalInterval}
    (hD : TrigInterval.magnitude D < 1/2) {δ : ℝ} (hδ : δ ∈ D)
    (hu : ∀ i, u i ∈ U i) (hv : ∀ i, v i ∈ V i) (hw : ∀ i, w i ∈ W i)
    (huv_mem : ∀ i, huv i ∈ Huv i) (huw_mem : ∀ i, huw i ∈ Huw i)
    (hvw_mem : ∀ i, hvw i ∈ Hvw i) :
    dot a (transportedThirdImage δ x u v w huv huw hvw k) ∈
      (projection A B C).pad (coefficientMagnitude A *
        TransportedThirdVariationalChecker.remainderRadius 0 U V W Huv Huw Hvw
          (frameBox B C) D) := by
  apply RationalInterval.pad_mem (projection_mem a ha B hk)
  apply dot_error_le a ha
  exact HigherVariationalTimePad.third_error x u v w huv huw hvw k
    hD hδ hu hv hw huv_mem huw_mem hvw_mem hk.world_mem

theorem hessian_mem (s : ℝ) (a x u v : Space) {A U V C : Box}
    (ha : ∀ i, a i ∈ A i) (B : Fin 3 → RationalVector)
    (hh : FrameMem B C (flowHessian s x u v)) {D : RationalInterval}
    (hD : TrigInterval.magnitude D < 1/2) {δ : ℝ} (hδ : δ ∈ D)
    (hu : ∀ i, flowDerivative s x u i ∈ U i)
    (hv : ∀ i, flowDerivative s x v i ∈ V i) :
    dot a (flowHessian (s+δ) x u v) ∈
      (projection A B C).pad (coefficientMagnitude A *
        TransportedSecondVariationalChecker.remainderRadius 0 U V (frameBox B C) D) := by
  have hm := transported_second_mem a (coverFlow s x) (flowDerivative s x u)
    (flowDerivative s x v) (flowHessian s x u v) ha B hh hD hδ hu hv
  rw [transportedSecondImage_flow] at hm
  simpa only [add_comm δ s] using hm

theorem third_mem (s : ℝ) (a x u v w : Space) {A U V W Huv Huw Hvw C : Box}
    (ha : ∀ i, a i ∈ A i) (B : Fin 3 → RationalVector)
    (hk : FrameMem B C (flowThirdDerivative s x u v w)) {D : RationalInterval}
    (hD : TrigInterval.magnitude D < 1/2) {δ : ℝ} (hδ : δ ∈ D)
    (hu : ∀ i, flowDerivative s x u i ∈ U i)
    (hv : ∀ i, flowDerivative s x v i ∈ V i)
    (hw : ∀ i, flowDerivative s x w i ∈ W i)
    (huv_mem : ∀ i, flowHessian s x u v i ∈ Huv i)
    (huw_mem : ∀ i, flowHessian s x u w i ∈ Huw i)
    (hvw_mem : ∀ i, flowHessian s x v w i ∈ Hvw i) :
    dot a (flowThirdDerivative (s+δ) x u v w) ∈
      (projection A B C).pad (coefficientMagnitude A *
        TransportedThirdVariationalChecker.remainderRadius 0 U V W Huv Huw Hvw
          (frameBox B C) D) := by
  have hm := transported_third_mem a (coverFlow s x) (flowDerivative s x u)
    (flowDerivative s x v) (flowDerivative s x w) (flowHessian s x u v)
    (flowHessian s x u w) (flowHessian s x v w) (flowThirdDerivative s x u v w)
    ha B hk hD hδ hu hv hw huv_mem huw_mem hvw_mem
  rw [transportedThirdImage_flow] at hm
  simpa only [add_comm δ s] using hm

end ABCFlow.HigherJetFrameTimeProjection


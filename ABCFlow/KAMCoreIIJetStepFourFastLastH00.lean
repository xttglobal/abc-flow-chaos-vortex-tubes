/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIJetStepFourData
import ABCFlow.ScaledHigherFastSteps

/-! A reusable candidate coefficient slice, not a full step certificate.
Order10 is the final recurrence order for the saved degree11 h00 channel.
All three coordinates and both sine/cosine inclusions are retained.
-/
set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536

namespace ABCFlow.KAMCoreIIJetStepFour

theorem h00_fast_last : ScaledHigherFastSteps.Second.Gate D
    integerh00 velocitiesh00 10 := by decide +kernel

theorem h00_cached_last : ∀ i : Fin 3,
    (ScaledHigherVelocityCache.Second.sinStep integerh00 velocitiesh00 10 i).Included
      (integerh00.QS 11 i) (D * D * 11) D ∧
    (ScaledHigherVelocityCache.Second.cosStep integerh00 velocitiesh00 10 i).Included
      (integerh00.QC 11 i) (D * D * 11) D :=
  (ScaledHigherFastSteps.Second.gate_iff D integerh00 velocitiesh00 10).mp h00_fast_last

end ABCFlow.KAMCoreIIJetStepFour

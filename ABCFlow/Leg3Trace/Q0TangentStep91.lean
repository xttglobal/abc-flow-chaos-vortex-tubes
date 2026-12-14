/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState92
import ABCFlow.Leg3Data.Q0TangentState91
import ABCFlow.Leg3Trace.Q0Step91

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step91 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step91
  inputBox := box91
  outputBox := box92
  tubeBox := ![![⟨(-107040307863725 : ℚ) / 1152921504606846976, (-75433634638997 : ℚ) / 1152921504606846976⟩, ⟨(-196592226003951 : ℚ) / 288230376151711744, (-700013251989317 : ℚ) / 1152921504606846976⟩, ⟨(-408410316545729 : ℚ) / 576460752303423488, (-733683567463359 : ℚ) / 1152921504606846976⟩], ![⟨(-234868287792781 : ℚ) / 576460752303423488, (-353112416653739 : ℚ) / 1152921504606846976⟩, ⟨(-3212801615938885 : ℚ) / 1152921504606846976, (-2855695723672411 : ℚ) / 1152921504606846976⟩, ⟨(-98944368250415 : ℚ) / 36028797018963968, (-351454084334105 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step91_accepted : step91.check = true := by
  apply step91.check_of_parts ABCFlow.Leg3Trace.Q0.step91_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0

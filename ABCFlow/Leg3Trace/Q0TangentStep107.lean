/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState108
import ABCFlow.Leg3Data.Q0TangentState107
import ABCFlow.Leg3Trace.Q0Step107

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step107 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step107
  inputBox := box107
  outputBox := box108
  tubeBox := ![![⟨(-41649315592433 : ℚ) / 1152921504606846976, (-602160719515 : ℚ) / 36028797018963968⟩, ⟨(-432201361619447 : ℚ) / 1152921504606846976, (-46235281853047 : ℚ) / 144115188075855872⟩, ⟨(-481151898791971 : ℚ) / 1152921504606846976, (-104370642583483 : ℚ) / 288230376151711744⟩], ![⟨(-56172313843133 : ℚ) / 1152921504606846976, (18420141798601 : ℚ) / 576460752303423488⟩, ⟨(-1764132351396643 : ℚ) / 1152921504606846976, (-1500264436216781 : ℚ) / 1152921504606846976⟩, ⟨(-1903209095049965 : ℚ) / 1152921504606846976, (-1644775880817537 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step107_accepted : step107.check = true := by
  apply step107.check_of_parts ABCFlow.Leg3Trace.Q0.step107_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0

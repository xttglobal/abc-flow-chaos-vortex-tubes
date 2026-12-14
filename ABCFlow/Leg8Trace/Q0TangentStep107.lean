/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState108
import ABCFlow.Leg8Data.Q0TangentState107
import ABCFlow.Leg8Trace.Q0Step107

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step107 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step107
  inputBox := box107
  outputBox := box108
  tubeBox := ![![⟨(-24668042885593 : ℚ) / 576460752303423488, (-11033696611931 : ℚ) / 576460752303423488⟩, ⟨(-259952089436315 : ℚ) / 576460752303423488, (-222224173598997 : ℚ) / 576460752303423488⟩, ⟨(-579079056161121 : ℚ) / 1152921504606846976, (-501974659730261 : ℚ) / 1152921504606846976⟩], ![⟨(-51347635631067 : ℚ) / 1152921504606846976, (1356818837359 : ℚ) / 36028797018963968⟩, ⟨(-110746790741267 : ℚ) / 72057594037927936, (-376247019361393 : ℚ) / 288230376151711744⟩, ⟨(-955655333466207 : ℚ) / 576460752303423488, (-825012578610095 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step107_accepted : step107.check = true := by
  apply step107.check_of_parts ABCFlow.Leg8Trace.Q0.step107_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0

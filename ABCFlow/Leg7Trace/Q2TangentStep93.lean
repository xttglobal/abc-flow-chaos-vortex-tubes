/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState94
import ABCFlow.Leg7Data.Q2TangentState93
import ABCFlow.Leg7Trace.Q2Step93

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step93 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step93
  inputBox := box93
  outputBox := box94
  tubeBox := ![![⟨(-180281813700287 : ℚ) / 1152921504606846976, (-69527862820977 : ℚ) / 576460752303423488⟩, ⟨(-564583892570799 : ℚ) / 576460752303423488, (-1016223509231415 : ℚ) / 1152921504606846976⟩, ⟨(-1165474012088693 : ℚ) / 1152921504606846976, (-1055618466303745 : ℚ) / 1152921504606846976⟩], ![⟨(-167681516889917 : ℚ) / 288230376151711744, (-535315045451245 : ℚ) / 1152921504606846976⟩, ⟨(-506412945027041 : ℚ) / 144115188075855872, (-3634226558175197 : ℚ) / 1152921504606846976⟩, ⟨(-3996458251538463 : ℚ) / 1152921504606846976, (-3579166403759285 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step93_accepted : step93.check = true := by
  apply step93.check_of_parts ABCFlow.Leg7Trace.Q2.step93_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

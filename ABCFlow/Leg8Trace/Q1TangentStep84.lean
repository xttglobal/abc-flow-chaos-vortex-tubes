/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState85
import ABCFlow.Leg8Data.Q1TangentState84
import ABCFlow.Leg8Trace.Q1Step84

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step84 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step84
  inputBox := box84
  outputBox := box85
  tubeBox := ![![⟨(73953524666555 : ℚ) / 1152921504606846976, (46229049281719 : ℚ) / 576460752303423488⟩, ⟨(-25135002679321 : ℚ) / 72057594037927936, (-178273981416989 : ℚ) / 576460752303423488⟩, ⟨(-455896575684881 : ℚ) / 1152921504606846976, (-202758201714771 : ℚ) / 576460752303423488⟩], ![⟨(171644508752823 : ℚ) / 1152921504606846976, (120717469033803 : ℚ) / 576460752303423488⟩, ⟨(-91639907931307 : ℚ) / 72057594037927936, (-1317497797501077 : ℚ) / 1152921504606846976⟩, ⟨(-1379087859897149 : ℚ) / 1152921504606846976, (-596254539789761 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step84_accepted : step84.check = true := by
  apply step84.check_of_parts ABCFlow.Leg8Trace.Q1.step84_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState14
import ABCFlow.Leg8Data.Q3TangentState13
import ABCFlow.Leg8Trace.Q3Step13

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step13 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step13
  inputBox := box13
  outputBox := box14
  tubeBox := ![![⟨(422355809573 : ℚ) / 576460752303423488, (1066759439987 : ℚ) / 1152921504606846976⟩, ⟨(-976920895721 : ℚ) / 1152921504606846976, (-405880258751 : ℚ) / 576460752303423488⟩, ⟨(817089267319 : ℚ) / 576460752303423488, (866415581405 : ℚ) / 576460752303423488⟩], ![⟨(-93682284874039 : ℚ) / 576460752303423488, (-163899080272429 : ℚ) / 1152921504606846976⟩, ⟨(-351125912638923 : ℚ) / 1152921504606846976, (-324146017063401 : ℚ) / 1152921504606846976⟩, ⟨(-9906406548443 : ℚ) / 36028797018963968, (-288749302295349 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step13_accepted : step13.check = true := by
  apply step13.check_of_parts ABCFlow.Leg8Trace.Q3.step13_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3

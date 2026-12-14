/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState20
import ABCFlow.Leg2Data.Q1TangentState19
import ABCFlow.Leg2Trace.Q1Step19

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step19 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step19
  inputBox := box19
  outputBox := box20
  tubeBox := ![![⟨(2048414089729 : ℚ) / 1152921504606846976, (2329737472991 : ℚ) / 1152921504606846976⟩, ⟨(-166755901367 : ℚ) / 576460752303423488, (-146429315863 : ℚ) / 576460752303423488⟩, ⟨(1130417766111 : ℚ) / 576460752303423488, (2477788897485 : ℚ) / 1152921504606846976⟩], ![⟨(-42531222728835 : ℚ) / 576460752303423488, (-72106227461235 : ℚ) / 1152921504606846976⟩, ⟨(-256843091719221 : ℚ) / 576460752303423488, (-485962811848803 : ℚ) / 1152921504606846976⟩, ⟨(-479305086798509 : ℚ) / 1152921504606846976, (-226045813686791 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step19_accepted : step19.check = true := by
  apply step19.check_of_parts ABCFlow.Leg2Trace.Q1.step19_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1

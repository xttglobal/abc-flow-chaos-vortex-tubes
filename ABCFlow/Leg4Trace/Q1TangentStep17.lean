/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState18
import ABCFlow.Leg4Data.Q1TangentState17
import ABCFlow.Leg4Trace.Q1Step17

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step17 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step17
  inputBox := box17
  outputBox := box18
  tubeBox := ![![⟨(1364425207687 : ℚ) / 1152921504606846976, (1570100922243 : ℚ) / 1152921504606846976⟩, ⟨(-383179182651 : ℚ) / 1152921504606846976, (-313201405413 : ℚ) / 1152921504606846976⟩, ⟨(828911647041 : ℚ) / 576460752303423488, (903144536235 : ℚ) / 576460752303423488⟩], ![⟨(-113784524204421 : ℚ) / 1152921504606846976, (-97955971238851 : ℚ) / 1152921504606846976⟩, ⟨(-458398597124279 : ℚ) / 1152921504606846976, (-430990249898501 : ℚ) / 1152921504606846976⟩, ⟨(-427026795495461 : ℚ) / 1152921504606846976, (-199754734672591 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step17_accepted : step17.check = true := by
  apply step17.check_of_parts ABCFlow.Leg4Trace.Q1.step17_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1

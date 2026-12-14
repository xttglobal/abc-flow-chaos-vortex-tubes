/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState84
import ABCFlow.Leg2Data.Q1TangentState83
import ABCFlow.Leg2Trace.Q1Step83

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step83 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step83
  inputBox := box83
  outputBox := box84
  tubeBox := ![![⟨(9781429210395 : ℚ) / 144115188075855872, (92506669790657 : ℚ) / 1152921504606846976⟩, ⟨(-312802488407125 : ℚ) / 1152921504606846976, (-139723312831971 : ℚ) / 576460752303423488⟩, ⟨(-355869691591361 : ℚ) / 1152921504606846976, (-158005580431983 : ℚ) / 576460752303423488⟩], ![⟨(228409785959703 : ℚ) / 1152921504606846976, (146561591203305 : ℚ) / 576460752303423488⟩, ⟨(-1321668634890403 : ℚ) / 1152921504606846976, (-600581418922339 : ℚ) / 576460752303423488⟩, ⟨(-4698892874037 : ℚ) / 4503599627370496, (-1033039550400405 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step83_accepted : step83.check = true := by
  apply step83.check_of_parts ABCFlow.Leg2Trace.Q1.step83_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1

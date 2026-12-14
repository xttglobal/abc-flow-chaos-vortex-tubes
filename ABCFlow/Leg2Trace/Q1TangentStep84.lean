/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState85
import ABCFlow.Leg2Data.Q1TangentState84
import ABCFlow.Leg2Trace.Q1Step84

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step84 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step84
  inputBox := box84
  outputBox := box85
  tubeBox := ![![⟨(3920416767689 : ℚ) / 72057594037927936, (39441557683645 : ℚ) / 576460752303423488⟩, ⟨(-352420462072309 : ℚ) / 1152921504606846976, (-156152094744465 : ℚ) / 576460752303423488⟩, ⟨(-399344616179797 : ℚ) / 1152921504606846976, (-355327891768801 : ℚ) / 1152921504606846976⟩], ![⟨(164309844290283 : ℚ) / 1152921504606846976, (233306353140409 : ℚ) / 1152921504606846976⟩, ⟨(-730795074285399 : ℚ) / 576460752303423488, (-1312576254300539 : ℚ) / 1152921504606846976⟩, ⟨(-689208245122507 : ℚ) / 576460752303423488, (-298279263912589 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step84_accepted : step84.check = true := by
  apply step84.check_of_parts ABCFlow.Leg2Trace.Q1.step84_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1

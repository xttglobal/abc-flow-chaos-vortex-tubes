/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState108
import ABCFlow.Leg8Data.Q1TangentState107
import ABCFlow.Leg8Trace.Q1Step107

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step107 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step107
  inputBox := box107
  outputBox := box108
  tubeBox := ![![⟨(-24801532510039 : ℚ) / 576460752303423488, (-11141737152767 : ℚ) / 576460752303423488⟩, ⟨(-521015050405689 : ℚ) / 1152921504606846976, (-222699009509469 : ℚ) / 576460752303423488⟩, ⟨(-290118083049661 : ℚ) / 576460752303423488, (-502952816175137 : ℚ) / 1152921504606846976⟩], ![⟨(-26409222199819 : ℚ) / 576460752303423488, (42515236162981 : ℚ) / 1152921504606846976⟩, ⟨(-1782867913952471 : ℚ) / 1152921504606846976, (-1514304164198285 : ℚ) / 1152921504606846976⟩, ⟨(-1922978339627957 : ℚ) / 1152921504606846976, (-1659999370991515 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step107_accepted : step107.check = true := by
  apply step107.check_of_parts ABCFlow.Leg8Trace.Q1.step107_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1

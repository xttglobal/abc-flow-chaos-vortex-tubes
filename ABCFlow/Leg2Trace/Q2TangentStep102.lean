/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState103
import ABCFlow.Leg2Data.Q2TangentState102
import ABCFlow.Leg2Trace.Q2Step102

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step102 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step102
  inputBox := box102
  outputBox := box103
  tubeBox := ![![⟨(-165656285317639 : ℚ) / 1152921504606846976, (-137202760178055 : ℚ) / 1152921504606846976⟩, ⟨(-411477029605161 : ℚ) / 576460752303423488, (-728905142466093 : ℚ) / 1152921504606846976⟩, ⟨(-884766404322323 : ℚ) / 1152921504606846976, (-788795215363161 : ℚ) / 1152921504606846976⟩], ![⟨(-16812477101383 : ℚ) / 36028797018963968, (-418020215305677 : ℚ) / 1152921504606846976⟩, ⟨(-1601266289855135 : ℚ) / 576460752303423488, (-1412253611938243 : ℚ) / 576460752303423488⟩, ⟨(-3336820903275369 : ℚ) / 1152921504606846976, (-2957003693995787 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step102_accepted : step102.check = true := by
  apply step102.check_of_parts ABCFlow.Leg2Trace.Q2.step102_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2

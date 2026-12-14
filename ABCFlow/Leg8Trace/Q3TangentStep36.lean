/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState37
import ABCFlow.Leg8Data.Q3TangentState36
import ABCFlow.Leg8Trace.Q3Step36

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step36 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step36
  inputBox := box36
  outputBox := box37
  tubeBox := ![![⟨(2762243868351 : ℚ) / 144115188075855872, (25602162496903 : ℚ) / 1152921504606846976⟩, ⟨(-3142586295497 : ℚ) / 288230376151711744, (-5135413406435 : ℚ) / 576460752303423488⟩, ⟨(7801177208809 : ℚ) / 576460752303423488, (4464138075291 : ℚ) / 288230376151711744⟩], ![⟨(85477178849269 : ℚ) / 1152921504606846976, (52201416495315 : ℚ) / 576460752303423488⟩, ⟨(-404525965599769 : ℚ) / 576460752303423488, (-402143910269007 : ℚ) / 576460752303423488⟩, ⟨(-331634243262991 : ℚ) / 576460752303423488, (-320806723746421 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step36_accepted : step36.check = true := by
  apply step36.check_of_parts ABCFlow.Leg8Trace.Q3.step36_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3

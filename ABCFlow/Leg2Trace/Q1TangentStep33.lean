/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState34
import ABCFlow.Leg2Data.Q1TangentState33
import ABCFlow.Leg2Trace.Q1Step33

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step33 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step33
  inputBox := box33
  outputBox := box34
  tubeBox := ![![⟨(3160805371121 : ℚ) / 288230376151711744, (14573325813647 : ℚ) / 1152921504606846976⟩, ⟨(-23435021565 : ℚ) / 4503599627370496, (-2417759088913 : ℚ) / 576460752303423488⟩, ⟨(4705440507493 : ℚ) / 576460752303423488, (10631589364029 : ℚ) / 1152921504606846976⟩], ![⟨(42750426720675 : ℚ) / 1152921504606846976, (13846529595295 : ℚ) / 288230376151711744⟩, ⟨(-789472606594105 : ℚ) / 1152921504606846976, (-779620519705997 : ℚ) / 1152921504606846976⟩, ⟨(-344287506811971 : ℚ) / 576460752303423488, (-681665874705979 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step33_accepted : step33.check = true := by
  apply step33.check_of_parts ABCFlow.Leg2Trace.Q1.step33_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1

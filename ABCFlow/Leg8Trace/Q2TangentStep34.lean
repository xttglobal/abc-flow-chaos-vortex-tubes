/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState35
import ABCFlow.Leg8Data.Q2TangentState34
import ABCFlow.Leg8Trace.Q2Step34

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step34 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step34
  inputBox := box34
  outputBox := box35
  tubeBox := ![![⟨(16569569291211 : ℚ) / 1152921504606846976, (19130341858223 : ℚ) / 1152921504606846976⟩, ⟨(-8378897522667 : ℚ) / 1152921504606846976, (-848612939685 : ℚ) / 144115188075855872⟩, ⟨(12089097749521 : ℚ) / 1152921504606846976, (3428005100469 : ℚ) / 288230376151711744⟩], ![⟨(27553602054039 : ℚ) / 576460752303423488, (17355934497599 : ℚ) / 288230376151711744⟩, ⟨(-400960321392981 : ℚ) / 576460752303423488, (-793769500089891 : ℚ) / 1152921504606846976⟩, ⟨(-344773760584209 : ℚ) / 576460752303423488, (-339121382003775 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step34_accepted : step34.check = true := by
  apply step34.check_of_parts ABCFlow.Leg8Trace.Q2.step34_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2

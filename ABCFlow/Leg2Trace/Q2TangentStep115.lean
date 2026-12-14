/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState116
import ABCFlow.Leg2Data.Q2TangentState115
import ABCFlow.Leg2Trace.Q2Step115

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step115 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step115
  inputBox := box115
  outputBox := box116
  tubeBox := ![![⟨(94161050062745 : ℚ) / 1152921504606846976, (57193223077509 : ℚ) / 576460752303423488⟩, ⟨(-119306040988623 : ℚ) / 1152921504606846976, (-83671021726397 : ℚ) / 1152921504606846976⟩, ⟨(-130645807993191 : ℚ) / 576460752303423488, (-62730538616885 : ℚ) / 288230376151711744⟩], ![⟨(482617994068709 : ℚ) / 1152921504606846976, (144204559341135 : ℚ) / 288230376151711744⟩, ⟨(-208556890986487 : ℚ) / 576460752303423488, (-253552193411137 : ℚ) / 1152921504606846976⟩, ⟨(-1077317362017093 : ℚ) / 1152921504606846976, (-1044030445845053 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step115_accepted : step115.check = true := by
  apply step115.check_of_parts ABCFlow.Leg2Trace.Q2.step115_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2

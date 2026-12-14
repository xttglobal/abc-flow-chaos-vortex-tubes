/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState73
import ABCFlow.Leg6Data.Q2TangentState72
import ABCFlow.Leg6Trace.Q2Step72

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step72 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step72
  inputBox := box72
  outputBox := box73
  tubeBox := ![![⟨(-78768555463153 : ℚ) / 1152921504606846976, (-67606511513809 : ℚ) / 1152921504606846976⟩, ⟨(-104908286283949 : ℚ) / 1152921504606846976, (-11765508736735 : ℚ) / 144115188075855872⟩, ⟨(34898056227407 : ℚ) / 1152921504606846976, (48400730392129 : ℚ) / 1152921504606846976⟩], ![⟨(-338700607465357 : ℚ) / 576460752303423488, (-572720590502535 : ℚ) / 1152921504606846976⟩, ⟨(-1147397566219045 : ℚ) / 1152921504606846976, (-526404365708323 : ℚ) / 576460752303423488⟩, ⟨(121180127759451 : ℚ) / 576460752303423488, (388727127587283 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step72_accepted : step72.check = true := by
  apply step72.check_of_parts ABCFlow.Leg6Trace.Q2.step72_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2

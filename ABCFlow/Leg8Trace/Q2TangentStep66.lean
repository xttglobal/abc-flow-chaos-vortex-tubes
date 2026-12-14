/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState67
import ABCFlow.Leg8Data.Q2TangentState66
import ABCFlow.Leg8Trace.Q2Step66

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step66 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step66
  inputBox := box66
  outputBox := box67
  tubeBox := ![![⟨(548529398240873 : ℚ) / 1152921504606846976, (305425761893763 : ℚ) / 576460752303423488⟩, ⟨(-586115574724091 : ℚ) / 1152921504606846976, (-264084304567317 : ℚ) / 576460752303423488⟩, ⟨(177106601382845 : ℚ) / 576460752303423488, (210378517608915 : ℚ) / 576460752303423488⟩], ![⟨(679296023645349 : ℚ) / 288230376151711744, (3072221236033801 : ℚ) / 1152921504606846976⟩, ⟨(-3328690222674227 : ℚ) / 1152921504606846976, (-2981813864505557 : ℚ) / 1152921504606846976⟩, ⟨(67794085466575 : ℚ) / 36028797018963968, (2501466071435749 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step66_accepted : step66.check = true := by
  apply step66.check_of_parts ABCFlow.Leg8Trace.Q2.step66_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2

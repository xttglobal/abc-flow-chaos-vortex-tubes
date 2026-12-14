/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState111
import ABCFlow.Leg8Data.Q0TangentState110
import ABCFlow.Leg8Trace.Q0Step110

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step110 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step110
  inputBox := box110
  outputBox := box111
  tubeBox := ![![⟨(255842865599 : ℚ) / 18014398509481984, (18817230722781 : ℚ) / 576460752303423488⟩, ⟨(-86632214264153 : ℚ) / 288230376151711744, (-292329672456785 : ℚ) / 1152921504606846976⟩, ⟨(-207831563442551 : ℚ) / 576460752303423488, (-367267153084267 : ℚ) / 1152921504606846976⟩], ![⟨(10522127313965 : ℚ) / 72057594037927936, (241675310834045 : ℚ) / 1152921504606846976⟩, ⟨(-587247387637903 : ℚ) / 576460752303423488, (-7636612287607 : ℚ) / 9007199254740992⟩, ⟨(-1392901088426253 : ℚ) / 1152921504606846976, (-1231449673828385 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step110_accepted : step110.check = true := by
  apply step110.check_of_parts ABCFlow.Leg8Trace.Q0.step110_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState128
import ABCFlow.Leg8Data.Q0TangentState127
import ABCFlow.Leg8Trace.Q0Step127

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step127 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step127
  inputBox := box127
  outputBox := box128
  tubeBox := ![![⟨(160718939802005 : ℚ) / 288230376151711744, (660293764942835 : ℚ) / 1152921504606846976⟩, ⟨(497958438298853 : ℚ) / 1152921504606846976, (513055910564697 : ℚ) / 1152921504606846976⟩, ⟨(-740474176828933 : ℚ) / 1152921504606846976, (-360986287162821 : ℚ) / 576460752303423488⟩], ![⟨(2629683044398483 : ℚ) / 1152921504606846976, (1366689414504043 : ℚ) / 576460752303423488⟩, ⟨(2137464631984795 : ℚ) / 1152921504606846976, (2225900750892425 : ℚ) / 1152921504606846976⟩, ⟨(-3080455660436201 : ℚ) / 1152921504606846976, (-742198691688397 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step127_accepted : step127.check = true := by
  apply step127.check_of_parts ABCFlow.Leg8Trace.Q0.step127_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0

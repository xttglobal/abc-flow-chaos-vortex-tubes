/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState39
import ABCFlow.Leg8Data.Q0TangentState38
import ABCFlow.Leg8Trace.Q0Step38

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step38 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step38
  inputBox := box38
  outputBox := box39
  tubeBox := ![![⟨(29719804304817 : ℚ) / 1152921504606846976, (1079487665591 : ℚ) / 36028797018963968⟩, ⟨(-1166381582195 : ℚ) / 72057594037927936, (-7670954739161 : ℚ) / 576460752303423488⟩, ⟨(20535415049763 : ℚ) / 1152921504606846976, (185271337203 : ℚ) / 9007199254740992⟩], ![⟨(62286172517835 : ℚ) / 576460752303423488, (9371309995661 : ℚ) / 72057594037927936⟩, ⟨(-811060658504709 : ℚ) / 1152921504606846976, (-807733601692001 : ℚ) / 1152921504606846976⟩, ⟨(-307090522471427 : ℚ) / 576460752303423488, (-145315847267919 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step38_accepted : step38.check = true := by
  apply step38.check_of_parts ABCFlow.Leg8Trace.Q0.step38_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0

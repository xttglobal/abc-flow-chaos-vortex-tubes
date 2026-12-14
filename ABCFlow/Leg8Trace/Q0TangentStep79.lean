/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState80
import ABCFlow.Leg8Data.Q0TangentState79
import ABCFlow.Leg8Trace.Q0Step79

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step79 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step79
  inputBox := box79
  outputBox := box80
  tubeBox := ![![⟨(145992765570799 : ℚ) / 1152921504606846976, (80053014583849 : ℚ) / 576460752303423488⟩, ⟨(-123805253557295 : ℚ) / 576460752303423488, (-58641585505221 : ℚ) / 288230376151711744⟩, ⟨(-15301912596473 : ℚ) / 72057594037927936, (-208963166545909 : ℚ) / 1152921504606846976⟩], ![⟨(232039874356723 : ℚ) / 576460752303423488, (541086850220831 : ℚ) / 1152921504606846976⟩, ⟨(-256908846695407 : ℚ) / 288230376151711744, (-1005803811649039 : ℚ) / 1152921504606846976⟩, ⟨(-150796822622037 : ℚ) / 288230376151711744, (-457102669472283 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step79_accepted : step79.check = true := by
  apply step79.check_of_parts ABCFlow.Leg8Trace.Q0.step79_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0

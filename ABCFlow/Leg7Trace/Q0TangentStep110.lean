/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState111
import ABCFlow.Leg7Data.Q0TangentState110
import ABCFlow.Leg7Trace.Q0Step110

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step110 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step110
  inputBox := box110
  outputBox := box111
  tubeBox := ![![⟨(-3951256259463 : ℚ) / 1152921504606846976, (10210891384503 : ℚ) / 576460752303423488⟩, ⟨(-422475453958561 : ℚ) / 1152921504606846976, (-358382227247731 : ℚ) / 1152921504606846976⟩, ⟨(-487491900273879 : ℚ) / 1152921504606846976, (-426237809240475 : ℚ) / 1152921504606846976⟩], ![⟨(113179157157717 : ℚ) / 1152921504606846976, (201367698719913 : ℚ) / 1152921504606846976⟩, ⟨(-753561456144251 : ℚ) / 576460752303423488, (-1264632708363109 : ℚ) / 1152921504606846976⟩, ⟨(-1694232151386949 : ℚ) / 1152921504606846976, (-738448864617253 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step110_accepted : step110.check = true := by
  apply step110.check_of_parts ABCFlow.Leg7Trace.Q0.step110_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

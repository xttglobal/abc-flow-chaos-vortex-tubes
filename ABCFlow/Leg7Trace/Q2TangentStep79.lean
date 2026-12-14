/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState80
import ABCFlow.Leg7Data.Q2TangentState79
import ABCFlow.Leg7Trace.Q2Step79

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step79 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step79
  inputBox := box79
  outputBox := box80
  tubeBox := ![![⟨(41944507775089 : ℚ) / 288230376151711744, (184462469976275 : ℚ) / 1152921504606846976⟩, ⟨(-62515391218657 : ℚ) / 288230376151711744, (-241940761979311 : ℚ) / 1152921504606846976⟩, ⟨(-221136385975501 : ℚ) / 1152921504606846976, (-183200484591929 : ℚ) / 1152921504606846976⟩], ![⟨(585292339618779 : ℚ) / 1152921504606846976, (5340630515647 : ℚ) / 9007199254740992⟩, ⟨(-288370682527509 : ℚ) / 288230376151711744, (-34659580162441 : ℚ) / 36028797018963968⟩, ⟨(-260983046957583 : ℚ) / 576460752303423488, (-353417820403765 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step79_accepted : step79.check = true := by
  apply step79.check_of_parts ABCFlow.Leg7Trace.Q2.step79_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

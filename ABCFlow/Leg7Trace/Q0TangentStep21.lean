/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState22
import ABCFlow.Leg7Data.Q0TangentState21
import ABCFlow.Leg7Trace.Q0Step21

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step21 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step21
  inputBox := box21
  outputBox := box22
  tubeBox := ![![⟨(2831305540853 : ℚ) / 1152921504606846976, (3202671758037 : ℚ) / 1152921504606846976⟩, ⟨(-403263058057 : ℚ) / 1152921504606846976, (-92571710441 : ℚ) / 288230376151711744⟩, ⟨(2885918802401 : ℚ) / 1152921504606846976, (793118875145 : ℚ) / 288230376151711744⟩], ![⟨(-62381341824389 : ℚ) / 1152921504606846976, (-25932888190341 : ℚ) / 576460752303423488⟩, ⟨(-293046364172671 : ℚ) / 576460752303423488, (-555655039640343 : ℚ) / 1152921504606846976⟩, ⟨(-554674282844193 : ℚ) / 1152921504606846976, (-525692632484427 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step21_accepted : step21.check = true := by
  apply step21.check_of_parts ABCFlow.Leg7Trace.Q0.step21_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

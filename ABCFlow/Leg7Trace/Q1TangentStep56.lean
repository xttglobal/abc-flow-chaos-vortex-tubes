/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState57
import ABCFlow.Leg7Data.Q1TangentState56
import ABCFlow.Leg7Trace.Q1Step56

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step56 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step56
  inputBox := box56
  outputBox := box57
  tubeBox := ![![⟨(433107620413943 : ℚ) / 1152921504606846976, (62127305523763 : ℚ) / 144115188075855872⟩, ⟨(-105364649603847 : ℚ) / 288230376151711744, (-180311090333437 : ℚ) / 576460752303423488⟩, ⟨(164050338873651 : ℚ) / 576460752303423488, (379135310294535 : ℚ) / 1152921504606846976⟩], ![⟨(2300122374433359 : ℚ) / 1152921504606846976, (1326730546232379 : ℚ) / 576460752303423488⟩, ⟨(-2737153137114197 : ℚ) / 1152921504606846976, (-602137538927085 : ℚ) / 288230376151711744⟩, ⟨(1579175013335719 : ℚ) / 1152921504606846976, (955623646906213 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step56_accepted : step56.check = true := by
  apply step56.check_of_parts ABCFlow.Leg7Trace.Q1.step56_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1

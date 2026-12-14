/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState58
import ABCFlow.Leg7Data.Q2TangentState57
import ABCFlow.Leg7Trace.Q2Step57

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step57 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step57
  inputBox := box57
  outputBox := box58
  tubeBox := ![![⟨(495772365207531 : ℚ) / 1152921504606846976, (281645177330375 : ℚ) / 576460752303423488⟩, ⟨(-486087918981569 : ℚ) / 1152921504606846976, (-210158838611985 : ℚ) / 576460752303423488⟩, ⟨(94509323214807 : ℚ) / 288230376151711744, (216017796251819 : ℚ) / 576460752303423488⟩], ![⟨(661900321626099 : ℚ) / 288230376151711744, (755643872339415 : ℚ) / 288230376151711744⟩, ⟨(-1545472001226157 : ℚ) / 576460752303423488, (-2731920292581341 : ℚ) / 1152921504606846976⟩, ⟨(1906312871705569 : ℚ) / 1152921504606846976, (282300950554473 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step57_accepted : step57.check = true := by
  apply step57.check_of_parts ABCFlow.Leg7Trace.Q2.step57_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

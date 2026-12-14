/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState88
import ABCFlow.Leg7Data.Q3TangentState87
import ABCFlow.Leg7Trace.Q3Step87

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step87 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step87
  inputBox := box87
  outputBox := box88
  tubeBox := ![![⟨(32145784751103 : ℚ) / 1152921504606846976, (7226056028669 : ℚ) / 144115188075855872⟩, ⟨(-548927148354263 : ℚ) / 1152921504606846976, (-240865863589151 : ℚ) / 576460752303423488⟩, ⟨(-151709353645737 : ℚ) / 288230376151711744, (-269994125684425 : ℚ) / 576460752303423488⟩], ![⟨(5899176705961 : ℚ) / 288230376151711744, (58455150659847 : ℚ) / 576460752303423488⟩, ⟨(-1027067346935683 : ℚ) / 576460752303423488, (-906849564762523 : ℚ) / 576460752303423488⟩, ⟨(-1000317496414865 : ℚ) / 576460752303423488, (-1742632648847495 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step87_accepted : step87.check = true := by
  apply step87.check_of_parts ABCFlow.Leg7Trace.Q3.step87_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3

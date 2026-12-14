/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState85
import ABCFlow.Leg7Data.Q3TangentState84
import ABCFlow.Leg7Trace.Q3Step84

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step84 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step84
  inputBox := box84
  outputBox := box85
  tubeBox := ![![⟨(97040896530213 : ℚ) / 1152921504606846976, (114473831687681 : ℚ) / 1152921504606846976⟩, ⟨(-189406706648755 : ℚ) / 576460752303423488, (-338650960761915 : ℚ) / 1152921504606846976⟩, ⟨(-26857625861471 : ℚ) / 72057594037927936, (-23822986193079 : ℚ) / 72057594037927936⟩], ![⟨(261536840726315 : ℚ) / 1152921504606846976, (335714366165789 : ℚ) / 1152921504606846976⟩, ⟨(-742321748409217 : ℚ) / 576460752303423488, (-1348716180478587 : ℚ) / 1152921504606846976⟩, ⟨(-336377112278399 : ℚ) / 288230376151711744, (-288135923366687 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step84_accepted : step84.check = true := by
  apply step84.check_of_parts ABCFlow.Leg7Trace.Q3.step84_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3

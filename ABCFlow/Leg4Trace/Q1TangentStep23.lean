/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState24
import ABCFlow.Leg4Data.Q1TangentState23
import ABCFlow.Leg4Trace.Q1Step23

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step23 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step23
  inputBox := box23
  outputBox := box24
  tubeBox := ![![⟨(742307513679 : ℚ) / 288230376151711744, (3365232058103 : ℚ) / 1152921504606846976⟩, ⟨(-29427769435 : ℚ) / 72057594037927936, (-46924557691 : ℚ) / 144115188075855872⟩, ⟨(359418041253 : ℚ) / 144115188075855872, (1584570973843 : ℚ) / 576460752303423488⟩], ![⟨(-2924937857149 : ℚ) / 72057594037927936, (-38147140166385 : ℚ) / 1152921504606846976⟩, ⟨(-620893691369023 : ℚ) / 1152921504606846976, (-148505138616245 : ℚ) / 288230376151711744⟩, ⟨(-584320930833001 : ℚ) / 1152921504606846976, (-558697280135665 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step23_accepted : step23.check = true := by
  apply step23.check_of_parts ABCFlow.Leg4Trace.Q1.step23_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1

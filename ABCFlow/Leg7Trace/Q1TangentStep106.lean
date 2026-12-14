/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState107
import ABCFlow.Leg7Data.Q1TangentState106
import ABCFlow.Leg7Trace.Q1Step106

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step106 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step106
  inputBox := box106
  outputBox := box107
  tubeBox := ![![⟨(-108777391892543 : ℚ) / 1152921504606846976, (-4702386446975 : ℚ) / 72057594037927936⟩, ⟨(-713881002276591 : ℚ) / 1152921504606846976, (-307183045427669 : ℚ) / 576460752303423488⟩, ⟨(-779380976885955 : ℚ) / 1152921504606846976, (-675629273867557 : ℚ) / 1152921504606846976⟩], ![⟨(-64479697607811 : ℚ) / 288230376151711744, (-16480439703965 : ℚ) / 144115188075855872⟩, ⟨(-1277911341533627 : ℚ) / 576460752303423488, (-546838176074527 : ℚ) / 288230376151711744⟩, ⟨(-2691137732162711 : ℚ) / 1152921504606846976, (-72393934876641 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step106_accepted : step106.check = true := by
  apply step106.check_of_parts ABCFlow.Leg7Trace.Q1.step106_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1

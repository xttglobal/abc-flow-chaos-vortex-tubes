/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState107
import ABCFlow.Leg8Data.Q1TangentState106
import ABCFlow.Leg8Trace.Q1Step106

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step106 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step106
  inputBox := box106
  outputBox := box107
  tubeBox := ![![⟨(-37737939669259 : ℚ) / 576460752303423488, (-45872201660185 : ℚ) / 1152921504606846976⟩, ⟨(-593142288444399 : ℚ) / 1152921504606846976, (-254338151640765 : ℚ) / 576460752303423488⟩, ⟨(-653615197429481 : ℚ) / 1152921504606846976, (-141509436418513 : ℚ) / 288230376151711744⟩], ![⟨(-4388246329759 : ℚ) / 36028797018963968, (-36171774799581 : ℚ) / 1152921504606846976⟩, ⟨(-253589977263091 : ℚ) / 144115188075855872, (-865190687243357 : ℚ) / 576460752303423488⟩, ⟨(-2161217336217873 : ℚ) / 1152921504606846976, (-1862165720305933 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step106_accepted : step106.check = true := by
  apply step106.check_of_parts ABCFlow.Leg8Trace.Q1.step106_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState90
import ABCFlow.Leg2Data.Q1TangentState89
import ABCFlow.Leg2Trace.Q1Step89

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step89 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step89
  inputBox := box89
  outputBox := box90
  tubeBox := ![![⟨(-54502187699297 : ℚ) / 1152921504606846976, (-24566072904659 : ℚ) / 1152921504606846976⟩, ⟨(-334138896211251 : ℚ) / 576460752303423488, (-587524125851743 : ℚ) / 1152921504606846976⟩, ⟨(-706926146865577 : ℚ) / 1152921504606846976, (-630351640509097 : ℚ) / 1152921504606846976⟩], ![⟨(-269514232391911 : ℚ) / 1152921504606846976, (-162128125692305 : ℚ) / 1152921504606846976⟩, ⟨(-164333988091737 : ℚ) / 72057594037927936, (-2313887648139171 : ℚ) / 1152921504606846976⟩, ⟨(-646826943762467 : ℚ) / 288230376151711744, (-568836252142815 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step89_accepted : step89.check = true := by
  apply step89.check_of_parts ABCFlow.Leg2Trace.Q1.step89_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState81
import ABCFlow.N0ReturnData.Q1TangentState80
import ABCFlow.N0ReturnTrace.Q1Step80

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step80 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step80
  inputBox := box80
  outputBox := box81
  tubeBox := ![![⟨(30920912927607 : ℚ) / 288230376151711744, (136058447857927 : ℚ) / 1152921504606846976⟩, ⟨(-249158041163533 : ℚ) / 1152921504606846976, (-231363547257829 : ℚ) / 1152921504606846976⟩, ⟨(-132665484073159 : ℚ) / 576460752303423488, (-230673388243217 : ℚ) / 1152921504606846976⟩], ![⟨(199666799843207 : ℚ) / 576460752303423488, (467801107603407 : ℚ) / 1152921504606846976⟩, ⟨(-1062334050516603 : ℚ) / 1152921504606846976, (-1015962848996351 : ℚ) / 1152921504606846976⟩, ⟨(-375318525374877 : ℚ) / 576460752303423488, (-605757152062303 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step80_accepted : step80.check = true := by
  apply step80.check_of_parts ABCFlow.N0ReturnTrace.Q1.step80_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1

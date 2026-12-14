/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState47
import ABCFlow.N0ReturnData.Q1TangentState46
import ABCFlow.N0ReturnTrace.Q1Step46

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step46 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step46
  inputBox := box46
  outputBox := box47
  tubeBox := ![![⟨(96480928924097 : ℚ) / 1152921504606846976, (14136771655669 : ℚ) / 144115188075855872⟩, ⟨(-79405128702569 : ℚ) / 1152921504606846976, (-66006510294465 : ℚ) / 1152921504606846976⟩, ⟨(67548807146807 : ℚ) / 1152921504606846976, (79877881349661 : ℚ) / 1152921504606846976⟩], ![⟨(500250548684427 : ℚ) / 1152921504606846976, (592647444337627 : ℚ) / 1152921504606846976⟩, ⟨(-979614815399237 : ℚ) / 1152921504606846976, (-926058690733781 : ℚ) / 1152921504606846976⟩, ⟨(-8935226928831 : ℚ) / 72057594037927936, (-5208449048975 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step46_accepted : step46.check = true := by
  apply step46.check_of_parts ABCFlow.N0ReturnTrace.Q1.step46_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1

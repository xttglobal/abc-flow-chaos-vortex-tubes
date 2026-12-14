/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState126
import ABCFlow.Leg8Data.Q1TangentState125
import ABCFlow.Leg8Trace.Q1Step125

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step125 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step125
  inputBox := box125
  outputBox := box126
  tubeBox := ![![⟨(506902143734193 : ℚ) / 1152921504606846976, (149291510807707 : ℚ) / 288230376151711744⟩, ⟨(364084082452803 : ℚ) / 1152921504606846976, (452341191116321 : ℚ) / 1152921504606846976⟩, ⟨(-680307017080317 : ℚ) / 1152921504606846976, (-73874339089893 : ℚ) / 144115188075855872⟩], ![⟨(2078514999734203 : ℚ) / 1152921504606846976, (2479857203800739 : ℚ) / 1152921504606846976⟩, ⟨(1593039429350473 : ℚ) / 1152921504606846976, (1980393203490093 : ℚ) / 1152921504606846976⟩, ⟨(-353862228163785 : ℚ) / 144115188075855872, (-2417087663710221 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step125_accepted : step125.check = true := by
  apply step125.check_of_parts ABCFlow.Leg8Trace.Q1.step125_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1

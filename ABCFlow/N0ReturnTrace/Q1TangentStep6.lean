/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState7
import ABCFlow.N0ReturnData.Q1TangentState6
import ABCFlow.N0ReturnTrace.Q1Step6

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step6 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step6
  inputBox := box6
  outputBox := box7
  tubeBox := ![![⟨(-126485461181 : ℚ) / 288230376151711744, (-364293686181 : ℚ) / 1152921504606846976⟩, ⟨(-488509650537 : ℚ) / 288230376151711744, (-1854851401811 : ℚ) / 1152921504606846976⟩, ⟨(276596939113 : ℚ) / 288230376151711744, (1225880102865 : ℚ) / 1152921504606846976⟩], ![⟨(-351640406789299 : ℚ) / 1152921504606846976, (-41639849857517 : ℚ) / 144115188075855872⟩, ⟨(-141967694082987 : ℚ) / 1152921504606846976, (-98202158038443 : ℚ) / 1152921504606846976⟩, ⟨(-59954573382229 : ℚ) / 576460752303423488, (-95363975040717 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step6_accepted : step6.check = true := by
  apply step6.check_of_parts ABCFlow.N0ReturnTrace.Q1.step6_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1

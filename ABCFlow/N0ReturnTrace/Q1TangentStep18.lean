/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState19
import ABCFlow.N0ReturnData.Q1TangentState18
import ABCFlow.N0ReturnTrace.Q1Step18

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step18 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step18
  inputBox := box18
  outputBox := box19
  tubeBox := ![![⟨(1927490282405 : ℚ) / 1152921504606846976, (1100956906961 : ℚ) / 576460752303423488⟩, ⟨(-400174659851 : ℚ) / 1152921504606846976, (-334322095585 : ℚ) / 1152921504606846976⟩, ⟨(2223107428883 : ℚ) / 1152921504606846976, (607567311711 : ℚ) / 288230376151711744⟩], ![⟨(-12255943374835 : ℚ) / 144115188075855872, (-83649685216195 : ℚ) / 1152921504606846976⟩, ⟨(-30384384878505 : ℚ) / 72057594037927936, (-114632484965059 : ℚ) / 288230376151711744⟩, ⟨(-452465144725853 : ℚ) / 1152921504606846976, (-425142036842073 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step18_accepted : step18.check = true := by
  apply step18.check_of_parts ABCFlow.N0ReturnTrace.Q1.step18_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState41
import ABCFlow.N0ReturnData.Q2TangentState40
import ABCFlow.N0ReturnTrace.Q2Step40

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step40 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step40
  inputBox := box40
  outputBox := box41
  tubeBox := ![![⟨(9484415476401 : ℚ) / 288230376151711744, (11055991343063 : ℚ) / 288230376151711744⟩, ⟨(-25929417271095 : ℚ) / 1152921504606846976, (-1338007168119 : ℚ) / 72057594037927936⟩, ⟨(1622544842031 : ℚ) / 72057594037927936, (7557832789367 : ℚ) / 288230376151711744⟩], ![⟨(180572989599823 : ℚ) / 1152921504606846976, (107802027635111 : ℚ) / 576460752303423488⟩, ⟨(-203948644087979 : ℚ) / 288230376151711744, (-808830284113113 : ℚ) / 1152921504606846976⟩, ⟨(-535191571986267 : ℚ) / 1152921504606846976, (-489423900251717 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step40_accepted : step40.check = true := by
  apply step40.check_of_parts ABCFlow.N0ReturnTrace.Q2.step40_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState101
import ABCFlow.N0ReturnData.Q1TangentState100
import ABCFlow.N0ReturnTrace.Q1Step100

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step100 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step100
  inputBox := box100
  outputBox := box101
  tubeBox := ![![⟨(-226542012967965 : ℚ) / 1152921504606846976, (-201298591985175 : ℚ) / 1152921504606846976⟩, ⟨(-531141493236833 : ℚ) / 576460752303423488, (-965772183367339 : ℚ) / 1152921504606846976⟩, ⟨(-563786528103951 : ℚ) / 576460752303423488, (-1032539700794941 : ℚ) / 1152921504606846976⟩], ![⟨(-363856938741719 : ℚ) / 576460752303423488, (-155474667173107 : ℚ) / 288230376151711744⟩, ⟨(-957909752290901 : ℚ) / 288230376151711744, (-1733688943869941 : ℚ) / 576460752303423488⟩, ⟨(-3949397531804107 : ℚ) / 1152921504606846976, (-898748388221659 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step100_accepted : step100.check = true := by
  apply step100.check_of_parts ABCFlow.N0ReturnTrace.Q1.step100_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1

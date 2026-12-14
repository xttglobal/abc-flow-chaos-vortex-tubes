/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState69
import ABCFlow.N0ReturnData.Q1TangentState68
import ABCFlow.N0ReturnTrace.Q1Step68

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step68 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step68
  inputBox := box68
  outputBox := box69
  tubeBox := ![![⟨(398810715024955 : ℚ) / 1152921504606846976, (113775663155819 : ℚ) / 288230376151711744⟩, ⟨(-109883898189119 : ℚ) / 288230376151711744, (-386278255319093 : ℚ) / 1152921504606846976⟩, ⟨(102371716894239 : ℚ) / 576460752303423488, (266804286170287 : ℚ) / 1152921504606846976⟩], ![⟨(2021094010769801 : ℚ) / 1152921504606846976, (2360062816288381 : ℚ) / 1152921504606846976⟩, ⟨(-2623807618634441 : ℚ) / 1152921504606846976, (-2286013422070543 : ℚ) / 1152921504606846976⟩, ⟨(1490266917527079 : ℚ) / 1152921504606846976, (1819595783322743 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step68_accepted : step68.check = true := by
  apply step68.check_of_parts ABCFlow.N0ReturnTrace.Q1.step68_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1

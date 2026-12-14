/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState12
import ABCFlow.N0ReturnData.Q1TangentState11
import ABCFlow.N0ReturnTrace.Q1Step11

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step11 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step11
  inputBox := box11
  outputBox := box12
  tubeBox := ![![⟨(192087020039 : ℚ) / 576460752303423488, (589593477435 : ℚ) / 1152921504606846976⟩, ⟨(-307980521165 : ℚ) / 288230376151711744, (-1058392917615 : ℚ) / 1152921504606846976⟩, ⟨(1408348813137 : ℚ) / 1152921504606846976, (1466798318587 : ℚ) / 1152921504606846976⟩], ![⟨(-58872964851683 : ℚ) / 288230376151711744, (-26173393496901 : ℚ) / 144115188075855872⟩, ⟨(-149053154511731 : ℚ) / 576460752303423488, (-33658927713655 : ℚ) / 144115188075855872⟩, ⟨(-259930411882715 : ℚ) / 1152921504606846976, (-115567622628957 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step11_accepted : step11.check = true := by
  apply step11.check_of_parts ABCFlow.N0ReturnTrace.Q1.step11_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1

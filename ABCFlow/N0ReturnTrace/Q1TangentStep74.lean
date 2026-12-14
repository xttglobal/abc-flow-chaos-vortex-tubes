/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState75
import ABCFlow.N0ReturnData.Q1TangentState74
import ABCFlow.N0ReturnTrace.Q1Step74

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step74 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step74
  inputBox := box74
  outputBox := box75
  tubeBox := ![![⟨(204130019078065 : ℚ) / 1152921504606846976, (114972154258229 : ℚ) / 576460752303423488⟩, ⟨(-237924149868975 : ℚ) / 1152921504606846976, (-54541159358483 : ℚ) / 288230376151711744⟩, ⟨(-66442754654617 : ℚ) / 1152921504606846976, (-815848308305 : ℚ) / 36028797018963968⟩], ![⟨(214354717030583 : ℚ) / 288230376151711744, (253887581745317 : ℚ) / 288230376151711744⟩, ⟨(-1299539090906311 : ℚ) / 1152921504606846976, (-288289214533967 : ℚ) / 288230376151711744⟩, ⟨(29138312730289 : ℚ) / 288230376151711744, (157875608130701 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step74_accepted : step74.check = true := by
  apply step74.check_of_parts ABCFlow.N0ReturnTrace.Q1.step74_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState104
import ABCFlow.N0ReturnData.Q2TangentState103
import ABCFlow.N0ReturnTrace.Q2Step103

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step103 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step103
  inputBox := box103
  outputBox := box104
  tubeBox := ![![⟨(-149108644081615 : ℚ) / 1152921504606846976, (-7408737668691 : ℚ) / 72057594037927936⟩, ⟨(-790008847696001 : ℚ) / 1152921504606846976, (-345163236682655 : ℚ) / 576460752303423488⟩, ⟨(-854026101782923 : ℚ) / 1152921504606846976, (-375862965567177 : ℚ) / 576460752303423488⟩], ![⟨(-430478665604957 : ℚ) / 1152921504606846976, (-311010527337747 : ℚ) / 1152921504606846976⟩, ⟨(-2871510258120531 : ℚ) / 1152921504606846976, (-2498624416186665 : ℚ) / 1152921504606846976⟩, ⟨(-3004800845465133 : ℚ) / 1152921504606846976, (-657178274193133 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step103_accepted : step103.check = true := by
  apply step103.check_of_parts ABCFlow.N0ReturnTrace.Q2.step103_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState107
import ABCFlow.N0ReturnData.Q3TangentState106
import ABCFlow.N0ReturnTrace.Q3Step106

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step106 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step106
  inputBox := box106
  outputBox := box107
  tubeBox := ![![⟨(-17079828800635 : ℚ) / 288230376151711744, (-2559618807789 : ℚ) / 72057594037927936⟩, ⟨(-547101899439395 : ℚ) / 1152921504606846976, (-469214676924843 : ℚ) / 1152921504606846976⟩, ⟨(-301719920733661 : ℚ) / 576460752303423488, (-130691098857791 : ℚ) / 288230376151711744⟩], ![⟨(-33414477485197 : ℚ) / 288230376151711744, (-3838574331431 : ℚ) / 144115188075855872⟩, ⟨(-2003751086812825 : ℚ) / 1152921504606846976, (-854660023689373 : ℚ) / 576460752303423488⟩, ⟨(-133614212546259 : ℚ) / 72057594037927936, (-921583495730047 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step106_accepted : step106.check = true := by
  apply step106.check_of_parts ABCFlow.N0ReturnTrace.Q3.step106_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

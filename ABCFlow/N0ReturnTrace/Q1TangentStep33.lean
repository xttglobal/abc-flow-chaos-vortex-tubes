/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState34
import ABCFlow.N0ReturnData.Q1TangentState33
import ABCFlow.N0ReturnTrace.Q1Step33

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step33 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step33
  inputBox := box33
  outputBox := box34
  tubeBox := ![![⟨(13586541883879 : ℚ) / 1152921504606846976, (3915122359853 : ℚ) / 288230376151711744⟩, ⟨(-6445492061911 : ℚ) / 1152921504606846976, (-5195082880475 : ℚ) / 1152921504606846976⟩, ⟨(10113118804421 : ℚ) / 1152921504606846976, (11424711394809 : ℚ) / 1152921504606846976⟩], ![⟨(10718479805231 : ℚ) / 288230376151711744, (27765297588205 : ℚ) / 576460752303423488⟩, ⟨(-789890486023381 : ℚ) / 1152921504606846976, (-48750273359745 : ℚ) / 72057594037927936⟩, ⟨(-43051644131861 : ℚ) / 72057594037927936, (-340961720828665 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step33_accepted : step33.check = true := by
  apply step33.check_of_parts ABCFlow.N0ReturnTrace.Q1.step33_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1

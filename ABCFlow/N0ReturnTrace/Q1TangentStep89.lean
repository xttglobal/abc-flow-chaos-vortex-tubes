/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState90
import ABCFlow.N0ReturnData.Q1TangentState89
import ABCFlow.N0ReturnTrace.Q1Step89

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step89 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step89
  inputBox := box89
  outputBox := box90
  tubeBox := ![![⟨(-58965175661541 : ℚ) / 1152921504606846976, (-6687852022297 : ℚ) / 288230376151711744⟩, ⟨(-179584183459693 : ℚ) / 288230376151711744, (-631517583729921 : ℚ) / 1152921504606846976⟩, ⟨(-759774842661105 : ℚ) / 1152921504606846976, (-677443784955241 : ℚ) / 1152921504606846976⟩], ![⟨(-135723384617523 : ℚ) / 576460752303423488, (-163658780934979 : ℚ) / 1152921504606846976⟩, ⟨(-329496883042971 : ℚ) / 144115188075855872, (-2319499609416567 : ℚ) / 1152921504606846976⟩, ⟨(-648424457525107 : ℚ) / 288230376151711744, (-1140376703215849 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step89_accepted : step89.check = true := by
  apply step89.check_of_parts ABCFlow.N0ReturnTrace.Q1.step89_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1

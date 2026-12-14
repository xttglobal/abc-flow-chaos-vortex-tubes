/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState117
import ABCFlow.N0ReturnData.Q1TangentState116
import ABCFlow.N0ReturnTrace.Q1Step116

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step116 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step116
  inputBox := box116
  outputBox := box117
  tubeBox := ![![⟨(120063977457729 : ℚ) / 1152921504606846976, (18068738819565 : ℚ) / 144115188075855872⟩, ⟨(-92543772397423 : ℚ) / 1152921504606846976, (-26573156366179 : ℚ) / 576460752303423488⟩, ⟨(-278872960427061 : ℚ) / 1152921504606846976, (-135848273636149 : ℚ) / 576460752303423488⟩], ![⟨(556429405723803 : ℚ) / 1152921504606846976, (665005450243503 : ℚ) / 1152921504606846976⟩, ⟨(-271586078573471 : ℚ) / 1152921504606846976, (-101151712636479 : ℚ) / 1152921504606846976⟩, ⟨(-1110209239241261 : ℚ) / 1152921504606846976, (-1050930679376751 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step116_accepted : step116.check = true := by
  apply step116.check_of_parts ABCFlow.N0ReturnTrace.Q1.step116_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1

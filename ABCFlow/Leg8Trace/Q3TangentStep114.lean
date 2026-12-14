/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState115
import ABCFlow.Leg8Data.Q3TangentState114
import ABCFlow.Leg8Trace.Q3Step114

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step114 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step114
  inputBox := box114
  outputBox := box115
  tubeBox := ![![⟨(87944602588399 : ℚ) / 1152921504606846976, (109356578746427 : ℚ) / 1152921504606846976⟩, ⟨(-179485907490547 : ℚ) / 1152921504606846976, (-8583852129791 : ℚ) / 72057594037927936⟩, ⟨(-311419029892691 : ℚ) / 1152921504606846976, (-292098755889801 : ℚ) / 1152921504606846976⟩], ![⟨(207471645939345 : ℚ) / 576460752303423488, (500501017166005 : ℚ) / 1152921504606846976⟩, ⟨(-291128212836465 : ℚ) / 576460752303423488, (-416889988878569 : ℚ) / 1152921504606846976⟩, ⟨(-1109092070364169 : ℚ) / 1152921504606846976, (-1048324532204987 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step114_accepted : step114.check = true := by
  apply step114.check_of_parts ABCFlow.Leg8Trace.Q3.step114_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3

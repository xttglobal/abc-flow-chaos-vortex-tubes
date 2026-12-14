/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState43
import ABCFlow.N0ReturnData.Q2TangentState42
import ABCFlow.N0ReturnTrace.Q2Step42

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step42 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step42
  inputBox := box42
  outputBox := box43
  tubeBox := ![![⟨(51561034533471 : ℚ) / 1152921504606846976, (60248061768759 : ℚ) / 1152921504606846976⟩, ⟨(-18902572636481 : ℚ) / 576460752303423488, (-7826470557831 : ℚ) / 288230376151711744⟩, ⟨(35286950033279 : ℚ) / 1152921504606846976, (20686221105177 : ℚ) / 576460752303423488⟩], ![⟨(63824012432599 : ℚ) / 288230376151711744, (151786094993211 : ℚ) / 576460752303423488⟩, ⟨(-209899063735203 : ℚ) / 288230376151711744, (-412092379676319 : ℚ) / 576460752303423488⟩, ⟨(-54701065228523 : ℚ) / 144115188075855872, (-188644505163395 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step42_accepted : step42.check = true := by
  apply step42.check_of_parts ABCFlow.N0ReturnTrace.Q2.step42_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

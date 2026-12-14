/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState63
import ABCFlow.N0ReturnData.Q1TangentState62
import ABCFlow.N0ReturnTrace.Q1Step62

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step62 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step62
  inputBox := box62
  outputBox := box63
  tubeBox := ![![⟨(680805399949307 : ℚ) / 1152921504606846976, (173355270033399 : ℚ) / 288230376151711744⟩, ⟨(-325812574967963 : ℚ) / 576460752303423488, (-79169901520919 : ℚ) / 144115188075855872⟩, ⟨(64138397055579 : ℚ) / 144115188075855872, (132408646849145 : ℚ) / 288230376151711744⟩], ![⟨(1852358153799947 : ℚ) / 576460752303423488, (3797490689122483 : ℚ) / 1152921504606846976⟩, ⟨(-3969692025669745 : ℚ) / 1152921504606846976, (-242244615543245 : ℚ) / 72057594037927936⟩, ⟨(3047455281833085 : ℚ) / 1152921504606846976, (3125748545718523 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step62_accepted : step62.check = true := by
  apply step62.check_of_parts ABCFlow.N0ReturnTrace.Q1.step62_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState22
import ABCFlow.N0ReturnData.Q2TangentState21
import ABCFlow.N0ReturnTrace.Q2Step21

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step21 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step21
  inputBox := box21
  outputBox := box22
  tubeBox := ![![⟨(2839137151821 : ℚ) / 1152921504606846976, (1608410026727 : ℚ) / 576460752303423488⟩, ⟨(-94092277687 : ℚ) / 288230376151711744, (-336550608407 : ℚ) / 1152921504606846976⟩, ⟨(1461148010293 : ℚ) / 576460752303423488, (200817906343 : ℚ) / 72057594037927936⟩], ![⟨(-62572779635855 : ℚ) / 1152921504606846976, (-3245735000543 : ℚ) / 72057594037927936⟩, ⟨(-568800461743795 : ℚ) / 1152921504606846976, (-541056842835745 : ℚ) / 1152921504606846976⟩, ⟨(-8314110695497 : ℚ) / 18014398509481984, (-505397888923283 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step21_accepted : step21.check = true := by
  apply step21.check_of_parts ABCFlow.N0ReturnTrace.Q2.step21_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

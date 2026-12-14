/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState52
import ABCFlow.N0ReturnData.Q1TangentState51
import ABCFlow.N0ReturnTrace.Q1Step51

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step51 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step51
  inputBox := box51
  outputBox := box52
  tubeBox := ![![⟨(212732759391187 : ℚ) / 1152921504606846976, (124339560016411 : ℚ) / 576460752303423488⟩, ⟨(-97769981879123 : ℚ) / 576460752303423488, (-163786036513733 : ℚ) / 1152921504606846976⟩, ⟨(78043789423779 : ℚ) / 576460752303423488, (184200587019947 : ℚ) / 1152921504606846976⟩], ![⟨(570332909973725 : ℚ) / 576460752303423488, (671265037016441 : ℚ) / 576460752303423488⟩, ⟨(-767054472154127 : ℚ) / 576460752303423488, (-1369984121246027 : ℚ) / 1152921504606846976⟩, ⟨(131174476458841 : ℚ) / 288230376151711744, (721598410950161 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step51_accepted : step51.check = true := by
  apply step51.check_of_parts ABCFlow.N0ReturnTrace.Q1.step51_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1

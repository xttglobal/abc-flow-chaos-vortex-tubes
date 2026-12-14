/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState12
import ABCFlow.N0ReturnData.Q3TangentState11
import ABCFlow.N0ReturnTrace.Q3Step11

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step11 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step11
  inputBox := box11
  outputBox := box12
  tubeBox := ![![⟨(192078723921 : ℚ) / 576460752303423488, (147387344089 : ℚ) / 288230376151711744⟩, ⟨(-308022851203 : ℚ) / 288230376151711744, (-264649860765 : ℚ) / 288230376151711744⟩, ⟨(352008810321 : ℚ) / 288230376151711744, (1466444845027 : ℚ) / 1152921504606846976⟩], ![⟨(-117722590746407 : ℚ) / 576460752303423488, (-3270919776851 : ℚ) / 18014398509481984⟩, ⟨(-298110062926277 : ℚ) / 1152921504606846976, (-269268810637447 : ℚ) / 1152921504606846976⟩, ⟨(-260034550377805 : ℚ) / 1152921504606846976, (-231237690598093 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step11_accepted : step11.check = true := by
  apply step11.check_of_parts ABCFlow.N0ReturnTrace.Q3.step11_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

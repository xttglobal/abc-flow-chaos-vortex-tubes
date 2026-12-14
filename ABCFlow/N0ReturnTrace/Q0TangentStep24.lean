/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState25
import ABCFlow.N0ReturnData.Q0TangentState24
import ABCFlow.N0ReturnTrace.Q0Step24

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step24 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step24
  inputBox := box24
  outputBox := box25
  tubeBox := ![![⟨(4128292179373 : ℚ) / 1152921504606846976, (4682835271489 : ℚ) / 1152921504606846976⟩, ⟨(-183172556025 : ℚ) / 288230376151711744, (-141992232979 : ℚ) / 288230376151711744⟩, ⟨(1948187614359 : ℚ) / 576460752303423488, (2149120646813 : ℚ) / 576460752303423488⟩], ![⟨(-17678272934185 : ℚ) / 576460752303423488, (-1679848198117 : ℚ) / 72057594037927936⟩, ⟨(-646501622528723 : ℚ) / 1152921504606846976, (-620236266129045 : ℚ) / 1152921504606846976⟩, ⟨(-603907648504731 : ℚ) / 1152921504606846976, (-289811871396069 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step24_accepted : step24.check = true := by
  apply step24.check_of_parts ABCFlow.N0ReturnTrace.Q0.step24_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0

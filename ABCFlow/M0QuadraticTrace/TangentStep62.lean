/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState63
import ABCFlow.M0QuadraticData.TangentState62
import ABCFlow.M0QuadraticTrace.Step62

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step62 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step62
  inputBox := box62
  outputBox := box63
  tubeBox := ![![⟨(-689147018599255 : ℚ) / 1152921504606846976, (-20692786723139 : ℚ) / 36028797018963968⟩, ⟨(259402527705087 : ℚ) / 576460752303423488, (539157698565595 : ℚ) / 1152921504606846976⟩, ⟨(-40775876990585 : ℚ) / 72057594037927936, (-309757596366461 : ℚ) / 576460752303423488⟩], ![⟨(1848985771770221 : ℚ) / 576460752303423488, (966398850116761 : ℚ) / 288230376151711744⟩, ⟨(-3239212541372807 : ℚ) / 1152921504606846976, (-3062970144287339 : ℚ) / 1152921504606846976⟩, ⟨(3851214167549705 : ℚ) / 1152921504606846976, (2024654589650173 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step62_accepted : step62.check = true := by
  apply step62.check_of_parts M0QuadraticTrace.step62_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace

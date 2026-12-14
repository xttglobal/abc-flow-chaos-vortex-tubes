/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState88
import ABCFlow.N0ReturnData.Q3TangentState87
import ABCFlow.N0ReturnTrace.Q3Step87

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step87 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step87
  inputBox := box87
  outputBox := box88
  tubeBox := ![![⟨(1199649282739 : ℚ) / 1152921504606846976, (6771845418875 : ℚ) / 288230376151711744⟩, ⟨(-555850136730087 : ℚ) / 1152921504606846976, (-487059161699831 : ℚ) / 1152921504606846976⟩, ⟨(-605184826313681 : ℚ) / 1152921504606846976, (-538740717163267 : ℚ) / 1152921504606846976⟩], ![⟨(-35166696192947 : ℚ) / 576460752303423488, (10620155958587 : ℚ) / 576460752303423488⟩, ⟨(-260760838608641 : ℚ) / 144115188075855872, (-1836348125029681 : ℚ) / 1152921504606846976⟩, ⟨(-1024179015039409 : ℚ) / 576460752303423488, (-1791799242595531 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step87_accepted : step87.check = true := by
  apply step87.check_of_parts ABCFlow.N0ReturnTrace.Q3.step87_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState34
import ABCFlow.M0QuadraticData.TangentState33
import ABCFlow.M0QuadraticTrace.Step33

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step33 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step33
  inputBox := box33
  outputBox := box34
  tubeBox := ![![⟨(-3374031004931 : ℚ) / 288230376151711744, (-11685831047065 : ℚ) / 1152921504606846976⟩, ⟨(4525298655909 : ℚ) / 1152921504606846976, (1400668276745 : ℚ) / 288230376151711744⟩, ⟨(-308608399573 : ℚ) / 36028797018963968, (-4348649897597 : ℚ) / 576460752303423488⟩], ![⟨(75822956666055 : ℚ) / 1152921504606846976, (84416642517619 : ℚ) / 1152921504606846976⟩, ⟨(178221549629111 : ℚ) / 288230376151711744, (11286781433073 : ℚ) / 18014398509481984⟩, ⟨(48268991968463 : ℚ) / 72057594037927936, (391546674705313 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step33_accepted : step33.check = true := by
  apply step33.check_of_parts M0QuadraticTrace.step33_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace

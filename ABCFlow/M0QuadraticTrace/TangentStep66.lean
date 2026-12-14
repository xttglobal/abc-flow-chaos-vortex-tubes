/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState67
import ABCFlow.M0QuadraticData.TangentState66
import ABCFlow.M0QuadraticTrace.Step66

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step66 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step66
  inputBox := box66
  outputBox := box67
  tubeBox := ![![⟨(-146733002985453 : ℚ) / 288230376151711744, (-32958382802067 : ℚ) / 72057594037927936⟩, ⟨(369230994562535 : ℚ) / 1152921504606846976, (215475498054681 : ℚ) / 576460752303423488⟩, ⟨(-71286599039323 : ℚ) / 144115188075855872, (-257756318416023 : ℚ) / 576460752303423488⟩], ![⟨(2866467285496403 : ℚ) / 1152921504606846976, (1610257911946843 : ℚ) / 576460752303423488⟩, ⟨(-84337688096739 : ℚ) / 36028797018963968, (-2379243774191683 : ℚ) / 1152921504606846976⟩, ⟨(393753773148069 : ℚ) / 144115188075855872, (3489106207143725 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step66_accepted : step66.check = true := by
  apply step66.check_of_parts M0QuadraticTrace.step66_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace

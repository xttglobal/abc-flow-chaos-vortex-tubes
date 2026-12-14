/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState70
import ABCFlow.M0QuadraticData.TangentState69
import ABCFlow.M0QuadraticTrace.Step69

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step69 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step69
  inputBox := box69
  outputBox := box70
  tubeBox := ![![⟨(-495640150114069 : ℚ) / 1152921504606846976, (-484126761636451 : ℚ) / 1152921504606846976⟩, ⟨(322722523012657 : ℚ) / 1152921504606846976, (334242330823431 : ℚ) / 1152921504606846976⟩, ⟨(-486374209656451 : ℚ) / 1152921504606846976, (-475486197529265 : ℚ) / 1152921504606846976⟩], ![⟨(2606880119331409 : ℚ) / 1152921504606846976, (166706759475709 : ℚ) / 72057594037927936⟩, ⟨(-1091230452828057 : ℚ) / 576460752303423488, (-533230446764297 : ℚ) / 288230376151711744⟩, ⟨(2897380836744229 : ℚ) / 1152921504606846976, (1477812965880151 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step69_accepted : step69.check = true := by
  apply step69.check_of_parts M0QuadraticTrace.step69_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace

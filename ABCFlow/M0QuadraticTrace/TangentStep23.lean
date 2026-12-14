/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState24
import ABCFlow.M0QuadraticData.TangentState23
import ABCFlow.M0QuadraticTrace.Step23

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step23 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step23
  inputBox := box23
  outputBox := box24
  tubeBox := ![![⟨(-1764480908419 : ℚ) / 576460752303423488, (-97159288221 : ℚ) / 36028797018963968⟩, ⟨(227919224041 : ℚ) / 576460752303423488, (69979361073 : ℚ) / 144115188075855872⟩, ⟨(-3263394232927 : ℚ) / 1152921504606846976, (-2952878569719 : ℚ) / 1152921504606846976⟩], ![⟨(4138557011517 : ℚ) / 72057594037927936, (71881366166827 : ℚ) / 1152921504606846976⟩, ⟨(589528801230451 : ℚ) / 1152921504606846976, (615972128859339 : ℚ) / 1152921504606846976⟩, ⟨(145502449150569 : ℚ) / 288230376151711744, (305181874777521 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step23_accepted : step23.check = true := by
  apply step23.check_of_parts M0QuadraticTrace.step23_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace

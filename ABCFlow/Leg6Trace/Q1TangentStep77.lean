/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState78
import ABCFlow.Leg6Data.Q1TangentState77
import ABCFlow.Leg6Trace.Q1Step77

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step77 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step77
  inputBox := box77
  outputBox := box78
  tubeBox := ![![⟨(-37944776559921 : ℚ) / 1152921504606846976, (-994155639565 : ℚ) / 36028797018963968⟩, ⟨(-34856256852237 : ℚ) / 576460752303423488, (-16273498307703 : ℚ) / 288230376151711744⟩, ⟨(-13149143651543 : ℚ) / 1152921504606846976, (-4476335349577 : ℚ) / 1152921504606846976⟩], ![⟨(-73540257119499 : ℚ) / 288230376151711744, (-29419180643141 : ℚ) / 144115188075855872⟩, ⟨(-433539687277969 : ℚ) / 576460752303423488, (-417482375982489 : ℚ) / 576460752303423488⟩, ⟨(-144317361254609 : ℚ) / 576460752303423488, (-191538192693193 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step77_accepted : step77.check = true := by
  apply step77.check_of_parts ABCFlow.Leg6Trace.Q1.step77_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

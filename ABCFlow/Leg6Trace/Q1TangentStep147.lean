/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState148
import ABCFlow.Leg6Data.Q1TangentState147
import ABCFlow.Leg6Trace.Q1Step147

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step147 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step147
  inputBox := box147
  outputBox := box148
  tubeBox := ![![⟨(-36854921218969 : ℚ) / 576460752303423488, (-17515498808597 : ℚ) / 576460752303423488⟩, ⟨(360596439960833 : ℚ) / 576460752303423488, (827099126691103 : ℚ) / 1152921504606846976⟩, ⟨(102114433912437 : ℚ) / 144115188075855872, (920804295759083 : ℚ) / 1152921504606846976⟩], ![⟨(-89569059427029 : ℚ) / 1152921504606846976, (2224475204861 : ℚ) / 288230376151711744⟩, ⟨(-34518642917271 : ℚ) / 18014398509481984, (-1929773169687687 : ℚ) / 1152921504606846976⟩, ⟨(-2021230440875837 : ℚ) / 1152921504606846976, (-1721830761114671 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step147_accepted : step147.check = true := by
  apply step147.check_of_parts ABCFlow.Leg6Trace.Q1.step147_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

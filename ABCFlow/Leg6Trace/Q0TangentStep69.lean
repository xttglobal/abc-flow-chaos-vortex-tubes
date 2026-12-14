/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState70
import ABCFlow.Leg6Data.Q0TangentState69
import ABCFlow.Leg6Trace.Q0Step69

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step69 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step69
  inputBox := box69
  outputBox := box70
  tubeBox := ![![⟨(-55284522712043 : ℚ) / 576460752303423488, (-99658736293707 : ℚ) / 1152921504606846976⟩, ⟨(-136595528403967 : ℚ) / 1152921504606846976, (-125279532556239 : ℚ) / 1152921504606846976⟩, ⟨(37073561458691 : ℚ) / 576460752303423488, (21943962287089 : ℚ) / 288230376151711744⟩], ![⟨(-968865235095439 : ℚ) / 1152921504606846976, (-3386219997509 : ℚ) / 4503599627370496⟩, ⟨(-1418709155088167 : ℚ) / 1152921504606846976, (-329627434485833 : ℚ) / 288230376151711744⟩, ⟨(332302231003913 : ℚ) / 576460752303423488, (813607542367091 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step69_accepted : step69.check = true := by
  apply step69.check_of_parts ABCFlow.Leg6Trace.Q0.step69_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

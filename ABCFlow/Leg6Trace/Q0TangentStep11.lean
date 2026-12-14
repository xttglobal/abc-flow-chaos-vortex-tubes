/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState12
import ABCFlow.Leg6Data.Q0TangentState11
import ABCFlow.Leg6Trace.Q0Step11

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step11 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step11
  inputBox := box11
  outputBox := box12
  tubeBox := ![![⟨(-1013631771573 : ℚ) / 72057594037927936, (-15676928181239 : ℚ) / 1152921504606846976⟩, ⟨(-1829658283215 : ℚ) / 144115188075855872, (-1688983972237 : ℚ) / 144115188075855872⟩, ⟨(1198239169597 : ℚ) / 1152921504606846976, (675873111189 : ℚ) / 576460752303423488⟩], ![⟨(-31745735334223 : ℚ) / 576460752303423488, (-26761847300099 : ℚ) / 576460752303423488⟩, ⟨(37597112183447 : ℚ) / 288230376151711744, (81904456546801 : ℚ) / 576460752303423488⟩, ⟨(173843417666027 : ℚ) / 1152921504606846976, (198569368704589 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step11_accepted : step11.check = true := by
  apply step11.check_of_parts ABCFlow.Leg6Trace.Q0.step11_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

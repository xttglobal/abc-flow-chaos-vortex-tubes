/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState129
import ABCFlow.Leg6Data.Q1TangentState128
import ABCFlow.Leg6Trace.Q1Step128

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step128 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step128
  inputBox := box128
  outputBox := box129
  tubeBox := ![![⟨(-756020284386839 : ℚ) / 1152921504606846976, (-335478293222469 : ℚ) / 576460752303423488⟩, ⟨(625248693210699 : ℚ) / 1152921504606846976, (702866520707077 : ℚ) / 1152921504606846976⟩, ⟨(-450033123081951 : ℚ) / 1152921504606846976, (-177545832267511 : ℚ) / 576460752303423488⟩], ![⟨(1349464969166597 : ℚ) / 576460752303423488, (3133348142259463 : ℚ) / 1152921504606846976⟩, ⟨(-3548386617708427 : ℚ) / 1152921504606846976, (-780789154946867 : ℚ) / 288230376151711744⟩, ⟨(2178480620037301 : ℚ) / 1152921504606846976, (2579857785233347 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step128_accepted : step128.check = true := by
  apply step128.check_of_parts ABCFlow.Leg6Trace.Q1.step128_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

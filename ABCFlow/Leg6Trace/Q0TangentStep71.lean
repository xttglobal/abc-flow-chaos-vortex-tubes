/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState72
import ABCFlow.Leg6Data.Q0TangentState71
import ABCFlow.Leg6Trace.Q0Step71

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step71 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step71
  inputBox := box71
  outputBox := box72
  tubeBox := ![![⟨(-89212779165189 : ℚ) / 1152921504606846976, (-38912463084423 : ℚ) / 576460752303423488⟩, ⟨(-115012697054125 : ℚ) / 1152921504606846976, (-51815407758155 : ℚ) / 576460752303423488⟩, ⟨(47375232411669 : ℚ) / 1152921504606846976, (30618439500573 : ℚ) / 576460752303423488⟩], ![⟨(-771991236159029 : ℚ) / 1152921504606846976, (-332796251704615 : ℚ) / 576460752303423488⟩, ⟨(-1231852685126171 : ℚ) / 1152921504606846976, (-1131426296265625 : ℚ) / 1152921504606846976⟩, ⟨(375776623378155 : ℚ) / 1152921504606846976, (263029718744333 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step71_accepted : step71.check = true := by
  apply step71.check_of_parts ABCFlow.Leg6Trace.Q0.step71_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

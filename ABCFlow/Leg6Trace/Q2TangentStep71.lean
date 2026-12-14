/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState72
import ABCFlow.Leg6Data.Q2TangentState71
import ABCFlow.Leg6Trace.Q2Step71

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step71 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step71
  inputBox := box71
  outputBox := box72
  tubeBox := ![![⟨(-89428026323481 : ℚ) / 1152921504606846976, (-78020396579419 : ℚ) / 1152921504606846976⟩, ⟨(-115231962412061 : ℚ) / 1152921504606846976, (-51914099083539 : ℚ) / 576460752303423488⟩, ⟨(47583405678407 : ℚ) / 1152921504606846976, (61466472992017 : ℚ) / 1152921504606846976⟩], ![⟨(-776288344360631 : ℚ) / 1152921504606846976, (-167351439175895 : ℚ) / 288230376151711744⟩, ⟨(-1236316741632883 : ℚ) / 1152921504606846976, (-1135391988872683 : ℚ) / 1152921504606846976⟩, ⟨(379317005530599 : ℚ) / 1152921504606846976, (265050631320519 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step71_accepted : step71.check = true := by
  apply step71.check_of_parts ABCFlow.Leg6Trace.Q2.step71_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2

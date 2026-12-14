/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState157
import ABCFlow.Leg6Data.Q3TangentState156
import ABCFlow.Leg6Trace.Q3Step156

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step156 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step156
  inputBox := box156
  outputBox := box157
  tubeBox := ![![⟨(174501679091207 : ℚ) / 576460752303423488, (98367733274545 : ℚ) / 288230376151711744⟩, ⟨(937399755591781 : ℚ) / 576460752303423488, (1994001272760763 : ℚ) / 1152921504606846976⟩, ⟨(972054119315059 : ℚ) / 576460752303423488, (2069099367909955 : ℚ) / 1152921504606846976⟩], ![⟨(-943213821069875 : ℚ) / 1152921504606846976, (-851515710114173 : ℚ) / 1152921504606846976⟩, ⟨(-5035921903015291 : ℚ) / 1152921504606846976, (-4676136645334761 : ℚ) / 1152921504606846976⟩, ⟨(-4937733669615503 : ℚ) / 1152921504606846976, (-2275053772050547 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step156_accepted : step156.check = true := by
  apply step156.check_of_parts ABCFlow.Leg6Trace.Q3.step156_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

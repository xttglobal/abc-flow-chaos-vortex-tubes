/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState72
import ABCFlow.Leg7Data.Q3TangentState71
import ABCFlow.Leg7Trace.Q3Step71

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step71 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step71
  inputBox := box71
  outputBox := box72
  tubeBox := ![![⟨(181229583471527 : ℚ) / 576460752303423488, (104326546762215 : ℚ) / 288230376151711744⟩, ⟨(-406358775680119 : ℚ) / 1152921504606846976, (-354405940847725 : ℚ) / 1152921504606846976⟩, ⟨(7534886731855 : ℚ) / 72057594037927936, (185486260921621 : ℚ) / 1152921504606846976⟩], ![⟨(862832534787899 : ℚ) / 576460752303423488, (256310668814675 : ℚ) / 144115188075855872⟩, ⟨(-292918149119697 : ℚ) / 144115188075855872, (-2015996587860279 : ℚ) / 1152921504606846976⟩, ⟨(1081952548007321 : ℚ) / 1152921504606846976, (354607796777495 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step71_accepted : step71.check = true := by
  apply step71.check_of_parts ABCFlow.Leg7Trace.Q3.step71_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3

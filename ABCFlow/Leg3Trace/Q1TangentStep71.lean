/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState72
import ABCFlow.Leg3Data.Q1TangentState71
import ABCFlow.Leg3Trace.Q1Step71

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step71 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step71
  inputBox := box71
  outputBox := box72
  tubeBox := ![![⟨(15523907551093 : ℚ) / 72057594037927936, (285328404174785 : ℚ) / 1152921504606846976⟩, ⟨(-279291218925609 : ℚ) / 1152921504606846976, (-30606185953189 : ℚ) / 144115188075855872⟩, ⟨(25613684593339 : ℚ) / 576460752303423488, (48690326359747 : ℚ) / 576460752303423488⟩], ![⟨(1321376017560263 : ℚ) / 1152921504606846976, (1574118875961217 : ℚ) / 1152921504606846976⟩, ⟨(-917210267527319 : ℚ) / 576460752303423488, (-49375840285381 : ℚ) / 36028797018963968⟩, ⟨(363924435101963 : ℚ) / 576460752303423488, (1000266203496789 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step71_accepted : step71.check = true := by
  apply step71.check_of_parts ABCFlow.Leg3Trace.Q1.step71_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1

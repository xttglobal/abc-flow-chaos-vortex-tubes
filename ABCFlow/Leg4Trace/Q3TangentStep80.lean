/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState81
import ABCFlow.Leg4Data.Q3TangentState80
import ABCFlow.Leg4Trace.Q3Step80

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step80 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step80
  inputBox := box80
  outputBox := box81
  tubeBox := ![![⟨(67199201493449 : ℚ) / 576460752303423488, (73431878873509 : ℚ) / 576460752303423488⟩, ⟨(-218104845002873 : ℚ) / 1152921504606846976, (-104114270478517 : ℚ) / 576460752303423488⟩, ⟨(-103655115140057 : ℚ) / 576460752303423488, (-43806142978873 : ℚ) / 288230376151711744⟩], ![⟨(462578206040661 : ℚ) / 1152921504606846976, (536967978149659 : ℚ) / 1152921504606846976⟩, ⟨(-956661966359549 : ℚ) / 1152921504606846976, (-116540673375215 : ℚ) / 144115188075855872⟩, ⟨(-257326753636873 : ℚ) / 576460752303423488, (-23441160511753 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step80_accepted : step80.check = true := by
  apply step80.check_of_parts ABCFlow.Leg4Trace.Q3.step80_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3

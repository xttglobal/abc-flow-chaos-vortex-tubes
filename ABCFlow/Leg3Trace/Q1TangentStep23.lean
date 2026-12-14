/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState24
import ABCFlow.Leg3Data.Q1TangentState23
import ABCFlow.Leg3Trace.Q1Step23

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step23 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step23
  inputBox := box23
  outputBox := box24
  tubeBox := ![![⟨(1577814440253 : ℚ) / 576460752303423488, (223510979717 : ℚ) / 72057594037927936⟩, ⟨(-492919803595 : ℚ) / 1152921504606846976, (-195935064183 : ℚ) / 576460752303423488⟩, ⟨(1531165864365 : ℚ) / 576460752303423488, (421815446557 : ℚ) / 144115188075855872⟩], ![⟨(-44107834556411 : ℚ) / 1152921504606846976, (-35114726943137 : ℚ) / 1152921504606846976⟩, ⟨(-38839722801525 : ℚ) / 72057594037927936, (-594453356803607 : ℚ) / 1152921504606846976⟩, ⟨(-581535661313923 : ℚ) / 1152921504606846976, (-278074354037927 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step23_accepted : step23.check = true := by
  apply step23.check_of_parts ABCFlow.Leg3Trace.Q1.step23_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1

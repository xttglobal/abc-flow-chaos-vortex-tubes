/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState82
import ABCFlow.Leg2Data.Q1TangentState81
import ABCFlow.Leg2Trace.Q1Step81

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step81 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step81
  inputBox := box81
  outputBox := box82
  tubeBox := ![![⟨(104089328843773 : ℚ) / 1152921504606846976, (14495041933861 : ℚ) / 144115188075855872⟩, ⟨(-126547190545249 : ℚ) / 576460752303423488, (-231431737388155 : ℚ) / 1152921504606846976⟩, ⟨(-280415865883581 : ℚ) / 1152921504606846976, (-246376280784471 : ℚ) / 1152921504606846976⟩], ![⟨(172078065348399 : ℚ) / 576460752303423488, (408024098495217 : ℚ) / 1152921504606846976⟩, ⟨(-1122743742899377 : ℚ) / 1152921504606846976, (-131656301623173 : ℚ) / 144115188075855872⟩, ⟨(-111410886948887 : ℚ) / 144115188075855872, (-92699819213809 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step81_accepted : step81.check = true := by
  apply step81.check_of_parts ABCFlow.Leg2Trace.Q1.step81_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1

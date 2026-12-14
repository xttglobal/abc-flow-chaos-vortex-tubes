/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState50
import ABCFlow.Leg4Data.Q1TangentState49
import ABCFlow.Leg4Trace.Q1Step49

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step49 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step49
  inputBox := box49
  outputBox := box50
  tubeBox := ![![⟨(127174189016959 : ℚ) / 1152921504606846976, (149268288345343 : ℚ) / 1152921504606846976⟩, ⟨(-6995990214067 : ℚ) / 72057594037927936, (-11658409019363 : ℚ) / 144115188075855872⟩, ⟨(11518647020131 : ℚ) / 144115188075855872, (13663150319371 : ℚ) / 144115188075855872⟩], ![⟨(661804801894907 : ℚ) / 1152921504606846976, (783933650773941 : ℚ) / 1152921504606846976⟩, ⟨(-67606388268433 : ℚ) / 72057594037927936, (-997536643128719 : ℚ) / 1152921504606846976⟩, ⟨(40081293262723 : ℚ) / 576460752303423488, (26142696850311 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step49_accepted : step49.check = true := by
  apply step49.check_of_parts ABCFlow.Leg4Trace.Q1.step49_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1

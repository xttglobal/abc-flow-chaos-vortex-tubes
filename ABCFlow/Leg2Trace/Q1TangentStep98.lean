/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState99
import ABCFlow.Leg2Data.Q1TangentState98
import ABCFlow.Leg2Trace.Q1Step98

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step98 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step98
  inputBox := box98
  outputBox := box99
  tubeBox := ![![⟨(-117330553906421 : ℚ) / 576460752303423488, (-112480253986919 : ℚ) / 576460752303423488⟩, ⟨(-552985946945793 : ℚ) / 576460752303423488, (-525969363795401 : ℚ) / 576460752303423488⟩, ⟨(-1157583101517493 : ℚ) / 1152921504606846976, (-69325381183701 : ℚ) / 72057594037927936⟩], ![⟨(-843644305288209 : ℚ) / 1152921504606846976, (-786301460819739 : ℚ) / 1152921504606846976⟩, ⟨(-2136126611134585 : ℚ) / 576460752303423488, (-2021316390490785 : ℚ) / 576460752303423488⟩, ⟨(-2171989574644245 : ℚ) / 576460752303423488, (-4140318226117257 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step98_accepted : step98.check = true := by
  apply step98.check_of_parts ABCFlow.Leg2Trace.Q1.step98_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1

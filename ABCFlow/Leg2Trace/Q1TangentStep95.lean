/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState96
import ABCFlow.Leg2Data.Q1TangentState95
import ABCFlow.Leg2Trace.Q1Step95

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step95 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step95
  inputBox := box95
  outputBox := box96
  tubeBox := ![![⟨(-14202475159911 : ℚ) / 72057594037927936, (-200824905354641 : ℚ) / 1152921504606846976⟩, ⟨(-562891006062637 : ℚ) / 576460752303423488, (-1056793403516587 : ℚ) / 1152921504606846976⟩, ⟨(-291043179865591 : ℚ) / 288230376151711744, (-1092090825331925 : ℚ) / 1152921504606846976⟩], ![⟨(-423608251083675 : ℚ) / 576460752303423488, (-94694084525535 : ℚ) / 144115188075855872⟩, ⟨(-1087660470083535 : ℚ) / 288230376151711744, (-2033971202385823 : ℚ) / 576460752303423488⟩, ⟨(-4360323684987085 : ℚ) / 1152921504606846976, (-2028824055166937 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step95_accepted : step95.check = true := by
  apply step95.check_of_parts ABCFlow.Leg2Trace.Q1.step95_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1

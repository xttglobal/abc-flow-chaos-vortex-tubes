/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState94
import ABCFlow.Leg2Data.Q0TangentState93
import ABCFlow.Leg2Trace.Q0Step93

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step93 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step93
  inputBox := box93
  outputBox := box94
  tubeBox := ![![⟨(-181630570382883 : ℚ) / 1152921504606846976, (-148187957225549 : ℚ) / 1152921504606846976⟩, ⟨(-507071538375357 : ℚ) / 576460752303423488, (-57660550210757 : ℚ) / 72057594037927936⟩, ⟨(-1044464033839359 : ℚ) / 1152921504606846976, (-477182390340195 : ℚ) / 576460752303423488⟩], ![⟨(-351562191338617 : ℚ) / 576460752303423488, (-293179171209301 : ℚ) / 576460752303423488⟩, ⟨(-3914970465413773 : ℚ) / 1152921504606846976, (-3551032412631341 : ℚ) / 1152921504606846976⟩, ⟨(-3879150992393533 : ℚ) / 1152921504606846976, (-3511356120720677 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step93_accepted : step93.check = true := by
  apply step93.check_of_parts ABCFlow.Leg2Trace.Q0.step93_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0

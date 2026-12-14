/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState5
import ABCFlow.Leg7Data.Q1TangentState4
import ABCFlow.Leg7Trace.Q1Step4

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step4 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step4
  inputBox := box4
  outputBox := box5
  tubeBox := ![![⟨(-724642081843 : ℚ) / 1152921504606846976, (-321374370247 : ℚ) / 576460752303423488⟩, ⟨(-2068617832791 : ℚ) / 1152921504606846976, (-1014443985947 : ℚ) / 576460752303423488⟩, ⟨(839439944037 : ℚ) / 1152921504606846976, (1026808859319 : ℚ) / 1152921504606846976⟩], ![⟨(-371085848277569 : ℚ) / 1152921504606846976, (-362249126810219 : ℚ) / 1152921504606846976⟩, ⟨(-53065161520353 : ℚ) / 1152921504606846976, (-5119606816417 : ℚ) / 1152921504606846976⟩, ⟨(-80354092663965 : ℚ) / 1152921504606846976, (-60554532703015 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step4_accepted : step4.check = true := by
  apply step4.check_of_parts ABCFlow.Leg7Trace.Q1.step4_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1

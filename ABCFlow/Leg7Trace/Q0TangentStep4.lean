/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState5
import ABCFlow.Leg7Data.Q0TangentState4
import ABCFlow.Leg7Trace.Q0Step4

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step4 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step4
  inputBox := box4
  outputBox := box5
  tubeBox := ![![⟨(-362309577331 : ℚ) / 576460752303423488, (-160683104383 : ℚ) / 288230376151711744⟩, ⟨(-2068602508395 : ℚ) / 1152921504606846976, (-2028875312399 : ℚ) / 1152921504606846976⟩, ⟨(839493574755 : ℚ) / 1152921504606846976, (128359467583 : ℚ) / 144115188075855872⟩], ![⟨(-371095105880219 : ℚ) / 1152921504606846976, (-181130673237089 : ℚ) / 576460752303423488⟩, ⟨(-53069189722557 : ℚ) / 1152921504606846976, (-2560893117137 : ℚ) / 576460752303423488⟩, ⟨(-80318229709911 : ℚ) / 1152921504606846976, (-30262343466595 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step4_accepted : step4.check = true := by
  apply step4.check_of_parts ABCFlow.Leg7Trace.Q0.step4_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

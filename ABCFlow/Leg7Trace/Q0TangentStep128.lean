/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState129
import ABCFlow.Leg7Data.Q0TangentState128
import ABCFlow.Leg7Trace.Q0Step128

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step128 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step128
  inputBox := box128
  outputBox := box129
  tubeBox := ![![⟨(676109664843669 : ℚ) / 1152921504606846976, (697414664265807 : ℚ) / 1152921504606846976⟩, ⟨(65468506492127 : ℚ) / 144115188075855872, (33885268403717 : ℚ) / 72057594037927936⟩, ⟨(-780766610513279 : ℚ) / 1152921504606846976, (-758044413190703 : ℚ) / 1152921504606846976⟩], ![⟨(2871016642126997 : ℚ) / 1152921504606846976, (3004921076529513 : ℚ) / 1152921504606846976⟩, ⟨(2328108371129199 : ℚ) / 1152921504606846976, (2442005649963323 : ℚ) / 1152921504606846976⟩, ⟨(-3375829895112643 : ℚ) / 1152921504606846976, (-3231097796609259 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step128_accepted : step128.check = true := by
  apply step128.check_of_parts ABCFlow.Leg7Trace.Q0.step128_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

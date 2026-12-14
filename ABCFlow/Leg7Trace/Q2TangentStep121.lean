/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState122
import ABCFlow.Leg7Data.Q2TangentState121
import ABCFlow.Leg7Trace.Q2Step121

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step121 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step121
  inputBox := box121
  outputBox := box122
  tubeBox := ![![⟨(247153695984901 : ℚ) / 1152921504606846976, (148150366414243 : ℚ) / 576460752303423488⟩, ⟨(61305141416961 : ℚ) / 1152921504606846976, (15030088226913 : ℚ) / 144115188075855872⟩, ⟨(-402975985083611 : ℚ) / 1152921504606846976, (-2812681142453 : ℚ) / 9007199254740992⟩], ![⟨(1071083248124609 : ℚ) / 1152921504606846976, (1297379966823277 : ℚ) / 1152921504606846976⟩, ⟨(374583178778377 : ℚ) / 1152921504606846976, (635062333501405 : ℚ) / 1152921504606846976⟩, ⟨(-1681805577028361 : ℚ) / 1152921504606846976, (-364605641301585 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step121_accepted : step121.check = true := by
  apply step121.check_of_parts ABCFlow.Leg7Trace.Q2.step121_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

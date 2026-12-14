/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState12
import ABCFlow.Leg7Data.Q2TangentState11
import ABCFlow.Leg7Trace.Q2Step11

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step11 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step11
  inputBox := box11
  outputBox := box12
  tubeBox := ![![⟨(47472618011 : ℚ) / 144115188075855872, (588054563335 : ℚ) / 1152921504606846976⟩, ⟨(-39864449783 : ℚ) / 36028797018963968, (-275675257585 : ℚ) / 288230376151711744⟩, ⟨(1402930765073 : ℚ) / 1152921504606846976, (729290899655 : ℚ) / 576460752303423488⟩], ![⟨(-116634022193157 : ℚ) / 576460752303423488, (-103721926657899 : ℚ) / 576460752303423488⟩, ⟨(-74051961958719 : ℚ) / 288230376151711744, (-133322668240709 : ℚ) / 576460752303423488⟩, ⟨(-269196062708855 : ℚ) / 1152921504606846976, (-240220168140185 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step11_accepted : step11.check = true := by
  apply step11.check_of_parts ABCFlow.Leg7Trace.Q2.step11_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

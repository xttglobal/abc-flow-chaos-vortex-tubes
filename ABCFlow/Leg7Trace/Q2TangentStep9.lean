/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState10
import ABCFlow.Leg7Data.Q2TangentState9
import ABCFlow.Leg7Trace.Q2Step9

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step9 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step9
  inputBox := box9
  outputBox := box10
  tubeBox := ![![⟨(-6696927803 : ℚ) / 288230376151711744, (5492709349 : ℚ) / 36028797018963968⟩, ⟨(-806151099339 : ℚ) / 576460752303423488, (-45003103887 : ℚ) / 36028797018963968⟩, ⟨(1316343944095 : ℚ) / 1152921504606846976, (170181410565 : ℚ) / 144115188075855872⟩], ![⟨(-142008093841457 : ℚ) / 576460752303423488, (-128980135222583 : ℚ) / 576460752303423488⟩, ⟨(-238886691945531 : ℚ) / 1152921504606846976, (-51268795226753 : ℚ) / 288230376151711744⟩, ⟨(-105806107972517 : ℚ) / 576460752303423488, (-45659597732339 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step9_accepted : step9.check = true := by
  apply step9.check_of_parts ABCFlow.Leg7Trace.Q2.step9_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState56
import ABCFlow.Leg7Data.Q0TangentState55
import ABCFlow.Leg7Trace.Q0Step55

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step55 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step55
  inputBox := box55
  outputBox := box56
  tubeBox := ![![⟨(375444240094733 : ℚ) / 1152921504606846976, (13561368542451 : ℚ) / 36028797018963968⟩, ⟨(-180685995451495 : ℚ) / 576460752303423488, (-306824055915679 : ℚ) / 1152921504606846976⟩, ⟨(141143604406383 : ℚ) / 576460752303423488, (82214611285625 : ℚ) / 288230376151711744⟩], ![⟨(1981800735829223 : ℚ) / 1152921504606846976, (287978487490337 : ℚ) / 144115188075855872⟩, ⟨(-1205807189502463 : ℚ) / 576460752303423488, (-1060499929908617 : ℚ) / 576460752303423488⟩, ⟨(639097991966423 : ℚ) / 576460752303423488, (395559154905727 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step55_accepted : step55.check = true := by
  apply step55.check_of_parts ABCFlow.Leg7Trace.Q0.step55_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

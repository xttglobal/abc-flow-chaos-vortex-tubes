/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState117
import ABCFlow.Leg7Data.Q0TangentState116
import ABCFlow.Leg7Trace.Q0Step116

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step116 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step116
  inputBox := box116
  outputBox := box117
  tubeBox := ![![⟨(111583739736399 : ℚ) / 1152921504606846976, (136609843225777 : ℚ) / 1152921504606846976⟩, ⟨(-75240413259725 : ℚ) / 576460752303423488, (-53143690300801 : ℚ) / 576460752303423488⟩, ⟨(-316860285500189 : ℚ) / 1152921504606846976, (-302517782278913 : ℚ) / 1152921504606846976⟩], ![⟨(522986604054145 : ℚ) / 1152921504606846976, (630486390214203 : ℚ) / 1152921504606846976⟩, ⟨(-489879361512691 : ℚ) / 1152921504606846976, (-37989598391447 : ℚ) / 144115188075855872⟩, ⟨(-591505110864685 : ℚ) / 576460752303423488, (-1136501930049753 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step116_accepted : step116.check = true := by
  apply step116.check_of_parts ABCFlow.Leg7Trace.Q0.step116_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

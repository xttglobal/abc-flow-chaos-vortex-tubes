/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState56
import ABCFlow.Leg8Data.Q2TangentState55
import ABCFlow.Leg8Trace.Q2Step55

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step55 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step55
  inputBox := box55
  outputBox := box56
  tubeBox := ![![⟨(410045957017551 : ℚ) / 1152921504606846976, (470476664124303 : ℚ) / 1152921504606846976⟩, ⟨(-99696862646531 : ℚ) / 288230376151711744, (-42657289812189 : ℚ) / 144115188075855872⟩, ⟨(310890199154985 : ℚ) / 1152921504606846976, (179567692971701 : ℚ) / 576460752303423488⟩], ![⟨(2104403361824741 : ℚ) / 1152921504606846976, (2426593320701643 : ℚ) / 1152921504606846976⟩, ⟨(-313157223748751 : ℚ) / 144115188075855872, (-2205644710067383 : ℚ) / 1152921504606846976⟩, ⟨(1446763116652297 : ℚ) / 1152921504606846976, (875002584941391 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step55_accepted : step55.check = true := by
  apply step55.check_of_parts ABCFlow.Leg8Trace.Q2.step55_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2

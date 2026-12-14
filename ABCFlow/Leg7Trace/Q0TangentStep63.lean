/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState64
import ABCFlow.Leg7Data.Q0TangentState63
import ABCFlow.Leg7Trace.Q0Step63

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step63 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step63
  inputBox := box63
  outputBox := box64
  tubeBox := ![![⟨(774576406079677 : ℚ) / 1152921504606846976, (197525868661289 : ℚ) / 288230376151711744⟩, ⟨(-742876173366109 : ℚ) / 1152921504606846976, (-719333801403885 : ℚ) / 1152921504606846976⟩, ⟨(586164383150287 : ℚ) / 1152921504606846976, (150687611937165 : ℚ) / 288230376151711744⟩], ![⟨(4109678157733303 : ℚ) / 1152921504606846976, (4199935430648809 : ℚ) / 1152921504606846976⟩, ⟨(-1099955463047005 : ℚ) / 288230376151711744, (-4278696559549295 : ℚ) / 1152921504606846976⟩, ⟨(3362555526151867 : ℚ) / 1152921504606846976, (1732312082549513 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step63_accepted : step63.check = true := by
  apply step63.check_of_parts ABCFlow.Leg7Trace.Q0.step63_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

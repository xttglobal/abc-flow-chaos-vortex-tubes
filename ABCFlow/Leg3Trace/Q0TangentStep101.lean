/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState102
import ABCFlow.Leg3Data.Q0TangentState101
import ABCFlow.Leg3Trace.Q0Step101

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step101 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step101
  inputBox := box101
  outputBox := box102
  tubeBox := ![![⟨(-45684800467609 : ℚ) / 288230376151711744, (-78866977484403 : ℚ) / 576460752303423488⟩, ⟨(-874729274747581 : ℚ) / 1152921504606846976, (-392680616948717 : ℚ) / 576460752303423488⟩, ⟨(-933509171971481 : ℚ) / 1152921504606846976, (-421881562064571 : ℚ) / 576460752303423488⟩], ![⟨(-322289358771135 : ℚ) / 576460752303423488, (-265487618887207 : ℚ) / 576460752303423488⟩, ⟨(-886647522672877 : ℚ) / 288230376151711744, (-3169632157267991 : ℚ) / 1152921504606846976⟩, ⟨(-1836748654258899 : ℚ) / 576460752303423488, (-3300025367449005 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step101_accepted : step101.check = true := by
  apply step101.check_of_parts ABCFlow.Leg3Trace.Q0.step101_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState53
import ABCFlow.Leg2Data.Q1TangentState52
import ABCFlow.Leg2Trace.Q1Step52

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step52 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step52
  inputBox := box52
  outputBox := box53
  tubeBox := ![![⟨(231301960525921 : ℚ) / 1152921504606846976, (134834377360021 : ℚ) / 576460752303423488⟩, ⟨(-54098156766101 : ℚ) / 288230376151711744, (-181864555867173 : ℚ) / 1152921504606846976⟩, ⟨(171330855741953 : ℚ) / 1152921504606846976, (201556466093297 : ℚ) / 1152921504606846976⟩], ![⟨(1336463129839071 : ℚ) / 1152921504606846976, (1567990679845819 : ℚ) / 1152921504606846976⟩, ⟨(-107784663499819 : ℚ) / 72057594037927936, (-764261698740981 : ℚ) / 576460752303423488⟩, ⟨(717967176479173 : ℚ) / 1152921504606846976, (940801786115283 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step52_accepted : step52.check = true := by
  apply step52.check_of_parts ABCFlow.Leg2Trace.Q1.step52_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1

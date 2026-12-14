/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState124
import ABCFlow.Leg8Data.Q0TangentState123
import ABCFlow.Leg8Trace.Q0Step123

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step123 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step123
  inputBox := box123
  outputBox := box124
  tubeBox := ![![⟨(94155150768381 : ℚ) / 288230376151711744, (447716681826441 : ℚ) / 1152921504606846976⟩, ⟨(14178292485189 : ℚ) / 72057594037927936, (301731702628547 : ℚ) / 1152921504606846976⟩, ⟨(-134122673890933 : ℚ) / 288230376151711744, (-233220848898479 : ℚ) / 576460752303423488⟩], ![⟨(770894039610561 : ℚ) / 576460752303423488, (1854091508156145 : ℚ) / 1152921504606846976⟩, ⟨(514272935177073 : ℚ) / 576460752303423488, (337796606388501 : ℚ) / 288230376151711744⟩, ⟨(-2201401733407431 : ℚ) / 1152921504606846976, (-937354624169477 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step123_accepted : step123.check = true := by
  apply step123.check_of_parts ABCFlow.Leg8Trace.Q0.step123_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0

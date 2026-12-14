/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState131
import ABCFlow.Leg6Data.Q0TangentState130
import ABCFlow.Leg6Trace.Q0Step130

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step130 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step130
  inputBox := box130
  outputBox := box131
  tubeBox := ![![⟨(-607292918169617 : ℚ) / 1152921504606846976, (-530079624634567 : ℚ) / 1152921504606846976⟩, ⟨(495824875419129 : ℚ) / 1152921504606846976, (141804689746769 : ℚ) / 288230376151711744⟩, ⟨(-274992964615853 : ℚ) / 1152921504606846976, (-184452810071123 : ℚ) / 1152921504606846976⟩], ![⟨(1996531421905057 : ℚ) / 1152921504606846976, (1194501271905611 : ℚ) / 576460752303423488⟩, ⟨(-1404352543601321 : ℚ) / 576460752303423488, (-1207855881420323 : ℚ) / 576460752303423488⟩, ⟨(738120357150093 : ℚ) / 576460752303423488, (57987490719235 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step130_accepted : step130.check = true := by
  apply step130.check_of_parts ABCFlow.Leg6Trace.Q0.step130_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

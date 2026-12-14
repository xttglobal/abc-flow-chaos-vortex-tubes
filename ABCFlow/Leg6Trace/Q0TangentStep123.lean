/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState124
import ABCFlow.Leg6Data.Q0TangentState123
import ABCFlow.Leg6Trace.Q0Step123

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step123 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step123
  inputBox := box123
  outputBox := box124
  tubeBox := ![![⟨(-1021866946714967 : ℚ) / 1152921504606846976, (-1001332441819401 : ℚ) / 1152921504606846976⟩, ⟨(224883296748481 : ℚ) / 288230376151711744, (464838621666205 : ℚ) / 576460752303423488⟩, ⟨(-47540900886847 : ℚ) / 72057594037927936, (-730789792782493 : ℚ) / 1152921504606846976⟩], ![⟨(2175220584911675 : ℚ) / 576460752303423488, (4486692324787883 : ℚ) / 1152921504606846976⟩, ⟨(-1196898201017699 : ℚ) / 288230376151711744, (-2331476767532773 : ℚ) / 576460752303423488⟩, ⟨(3615309549498375 : ℚ) / 1152921504606846976, (116572962860409 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step123_accepted : step123.check = true := by
  apply step123.check_of_parts ABCFlow.Leg6Trace.Q0.step123_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

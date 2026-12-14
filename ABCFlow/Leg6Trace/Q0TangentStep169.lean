/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState170
import ABCFlow.Leg6Data.Q0TangentState169
import ABCFlow.Leg6Trace.Q0Step169

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step169 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step169
  inputBox := box169
  outputBox := box170
  tubeBox := ![![⟨(160274189823 : ℚ) / 576460752303423488, (18582601239681 : ℚ) / 576460752303423488⟩, ⟨(568552819495343 : ℚ) / 1152921504606846976, (670017869654383 : ℚ) / 1152921504606846976⟩, ⟨(320681331024447 : ℚ) / 576460752303423488, (23268703234225 : ℚ) / 36028797018963968⟩], ![⟨(64849572776067 : ℚ) / 576460752303423488, (229422746556877 : ℚ) / 1152921504606846976⟩, ⟨(-54337795314595 : ℚ) / 36028797018963968, (-363397228222321 : ℚ) / 288230376151711744⟩, ⟨(-883890816162341 : ℚ) / 576460752303423488, (-747706832233405 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step169_accepted : step169.check = true := by
  apply step169.check_of_parts ABCFlow.Leg6Trace.Q0.step169_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

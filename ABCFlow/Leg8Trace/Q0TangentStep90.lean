/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState91
import ABCFlow.Leg8Data.Q0TangentState90
import ABCFlow.Leg8Trace.Q0Step90

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step90 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step90
  inputBox := box90
  outputBox := box91
  tubeBox := ![![⟨(-96117025735315 : ℚ) / 1152921504606846976, (-29504927222477 : ℚ) / 576460752303423488⟩, ⟨(-860840427018705 : ℚ) / 1152921504606846976, (-760402719596903 : ℚ) / 1152921504606846976⟩, ⟨(-112664602830833 : ℚ) / 144115188075855872, (-805583956050341 : ℚ) / 1152921504606846976⟩], ![⟨(-93614463805661 : ℚ) / 288230376151711744, (-129612892011729 : ℚ) / 576460752303423488⟩, ⟨(-1473646287219167 : ℚ) / 576460752303423488, (-2602025949258025 : ℚ) / 1152921504606846976⟩, ⟨(-2900294364164779 : ℚ) / 1152921504606846976, (-1279674432933445 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step90_accepted : step90.check = true := by
  apply step90.check_of_parts ABCFlow.Leg8Trace.Q0.step90_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0

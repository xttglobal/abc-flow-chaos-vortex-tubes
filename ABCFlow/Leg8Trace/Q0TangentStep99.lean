/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState100
import ABCFlow.Leg8Data.Q0TangentState99
import ABCFlow.Leg8Trace.Q0Step99

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step99 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step99
  inputBox := box99
  outputBox := box100
  tubeBox := ![![⟨(-32792870725677 : ℚ) / 144115188075855872, (-242515356120237 : ℚ) / 1152921504606846976⟩, ⟨(-1225647103331087 : ℚ) / 1152921504606846976, (-569439658443473 : ℚ) / 576460752303423488⟩, ⟨(-322731794439783 : ℚ) / 288230376151711744, (-1208600711549909 : ℚ) / 1152921504606846976⟩], ![⟨(-809609711964063 : ℚ) / 1152921504606846976, (-362248181887163 : ℚ) / 576460752303423488⟩, ⟨(-4140910491254615 : ℚ) / 1152921504606846976, (-1914214971373335 : ℚ) / 576460752303423488⟩, ⟨(-4236694893796151 : ℚ) / 1152921504606846976, (-3943334899644671 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step99_accepted : step99.check = true := by
  apply step99.check_of_parts ABCFlow.Leg8Trace.Q0.step99_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0

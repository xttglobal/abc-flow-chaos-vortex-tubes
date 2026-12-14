/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState17
import ABCFlow.Leg6Data.Q0TangentState16
import ABCFlow.Leg6Trace.Q0Step16

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step16 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step16
  inputBox := box16
  outputBox := box17
  tubeBox := ![![⟨(-18061630216613 : ℚ) / 1152921504606846976, (-17765283858273 : ℚ) / 1152921504606846976⟩, ⟨(-20702892136299 : ℚ) / 1152921504606846976, (-19395979790325 : ℚ) / 1152921504606846976⟩, ⟨(-854725735709 : ℚ) / 1152921504606846976, (-215535226647 : ℚ) / 1152921504606846976⟩], ![⟨(-130811664880427 : ℚ) / 1152921504606846976, (-114776136483973 : ℚ) / 1152921504606846976⟩, ⟨(62201964831923 : ℚ) / 288230376151711744, (140389057291561 : ℚ) / 576460752303423488⟩, ⟨(333269312425457 : ℚ) / 1152921504606846976, (378993815494097 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step16_accepted : step16.check = true := by
  apply step16.check_of_parts ABCFlow.Leg6Trace.Q0.step16_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

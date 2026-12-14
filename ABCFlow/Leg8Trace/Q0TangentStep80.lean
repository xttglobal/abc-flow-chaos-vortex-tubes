/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState81
import ABCFlow.Leg8Data.Q0TangentState80
import ABCFlow.Leg8Trace.Q0Step80

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step80 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step80
  inputBox := box80
  outputBox := box81
  tubeBox := ![![⟨(133840385440245 : ℚ) / 1152921504606846976, (36801021125045 : ℚ) / 288230376151711744⟩, ⟨(-66401740777787 : ℚ) / 288230376151711744, (-246998626307193 : ℚ) / 1152921504606846976⟩, ⟨(-281368396068769 : ℚ) / 1152921504606846976, (-244279381255823 : ℚ) / 1152921504606846976⟩], ![⟨(406271352851095 : ℚ) / 1152921504606846976, (475983058605727 : ℚ) / 1152921504606846976⟩, ⟨(-532514721791405 : ℚ) / 576460752303423488, (-63768453542139 : ℚ) / 72057594037927936⟩, ⟨(-370873527857423 : ℚ) / 576460752303423488, (-596022034440503 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step80_accepted : step80.check = true := by
  apply step80.check_of_parts ABCFlow.Leg8Trace.Q0.step80_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0

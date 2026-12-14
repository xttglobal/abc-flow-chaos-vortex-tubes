/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState61
import ABCFlow.Leg2Data.Q0TangentState60
import ABCFlow.Leg2Trace.Q0Step60

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step60 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step60
  inputBox := box60
  outputBox := box61
  tubeBox := ![![⟨(601711263719197 : ℚ) / 1152921504606846976, (644154529474097 : ℚ) / 1152921504606846976⟩, ⟨(-18495075377579 : ℚ) / 36028797018963968, (-545565242594993 : ℚ) / 1152921504606846976⟩, ⟨(463688661094661 : ℚ) / 1152921504606846976, (15519341305249 : ℚ) / 36028797018963968⟩], ![⟨(1764100888999865 : ℚ) / 576460752303423488, (3785777922700683 : ℚ) / 1152921504606846976⟩, ⟨(-3903535272442353 : ℚ) / 1152921504606846976, (-3626935954487145 : ℚ) / 1152921504606846976⟩, ⟨(2829416226808119 : ℚ) / 1152921504606846976, (1541091386621257 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step60_accepted : step60.check = true := by
  apply step60.check_of_parts ABCFlow.Leg2Trace.Q0.step60_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0

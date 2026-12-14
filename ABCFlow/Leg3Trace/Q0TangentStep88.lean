/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState89
import ABCFlow.Leg3Data.Q0TangentState88
import ABCFlow.Leg3Trace.Q0Step88

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step88 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step88
  inputBox := box88
  outputBox := box89
  tubeBox := ![![⟨(-9991598019217 : ℚ) / 576460752303423488, (157923378673 : ℚ) / 36028797018963968⟩, ⟨(-547327347156059 : ℚ) / 1152921504606846976, (-479817148237005 : ℚ) / 1152921504606846976⟩, ⟨(-588048498830359 : ℚ) / 1152921504606846976, (-261822400457123 : ℚ) / 576460752303423488⟩], ![⟨(-74435787912343 : ℚ) / 576460752303423488, (-52479911028423 : ℚ) / 1152921504606846976⟩, ⟨(-1136502465762527 : ℚ) / 576460752303423488, (-1998252004808727 : ℚ) / 1152921504606846976⟩, ⟨(-2235348978248305 : ℚ) / 1152921504606846976, (-1959203221964255 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step88_accepted : step88.check = true := by
  apply step88.check_of_parts ABCFlow.Leg3Trace.Q0.step88_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0

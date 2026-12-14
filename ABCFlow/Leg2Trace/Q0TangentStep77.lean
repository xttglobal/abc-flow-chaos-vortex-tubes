/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState78
import ABCFlow.Leg2Data.Q0TangentState77
import ABCFlow.Leg2Trace.Q0Step77

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step77 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step77
  inputBox := box77
  outputBox := box78
  tubeBox := ![![⟨(147405616338343 : ℚ) / 1152921504606846976, (81192936957739 : ℚ) / 576460752303423488⟩, ⟨(-198486100400985 : ℚ) / 1152921504606846976, (-195223028464235 : ℚ) / 1152921504606846976⟩, ⟨(-77295730973589 : ℚ) / 576460752303423488, (-123064421138737 : ℚ) / 1152921504606846976⟩], ![⟨(145518192219745 : ℚ) / 288230376151711744, (679675858024103 : ℚ) / 1152921504606846976⟩, ⟨(-1049071367740887 : ℚ) / 1152921504606846976, (-494194580540129 : ℚ) / 576460752303423488⟩, ⟨(-83732743007831 : ℚ) / 288230376151711744, (-44964294704215 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step77_accepted : step77.check = true := by
  apply step77.check_of_parts ABCFlow.Leg2Trace.Q0.step77_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0

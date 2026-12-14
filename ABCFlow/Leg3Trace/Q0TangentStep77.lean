/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState78
import ABCFlow.Leg3Data.Q0TangentState77
import ABCFlow.Leg3Trace.Q0Step77

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step77 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step77
  inputBox := box77
  outputBox := box78
  tubeBox := ![![⟨(140456198688535 : ℚ) / 1152921504606846976, (154797490500343 : ℚ) / 1152921504606846976⟩, ⟨(-2931040347557 : ℚ) / 18014398509481984, (-91988641826785 : ℚ) / 576460752303423488⟩, ⟨(-142418731498449 : ℚ) / 1152921504606846976, (-28128767343825 : ℚ) / 288230376151711744⟩], ![⟨(293991648736713 : ℚ) / 576460752303423488, (686753170896471 : ℚ) / 1152921504606846976⟩, ⟨(-1048385648853123 : ℚ) / 1152921504606846976, (-984856408463185 : ℚ) / 1152921504606846976⟩, ⟨(-315039664881743 : ℚ) / 1152921504606846976, (-39909611510187 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step77_accepted : step77.check = true := by
  apply step77.check_of_parts ABCFlow.Leg3Trace.Q0.step77_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0

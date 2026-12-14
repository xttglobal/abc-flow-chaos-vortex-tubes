/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState76
import ABCFlow.Leg4Data.Q3TangentState75
import ABCFlow.Leg4Trace.Q3Step75

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step75 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step75
  inputBox := box75
  outputBox := box76
  tubeBox := ![![⟨(202326607897357 : ℚ) / 1152921504606846976, (114484617856917 : ℚ) / 576460752303423488⟩, ⟨(-118506800240515 : ℚ) / 576460752303423488, (-215533734475859 : ℚ) / 1152921504606846976⟩, ⟨(-23426806381675 : ℚ) / 576460752303423488, (-3200294768761 : ℚ) / 576460752303423488⟩], ![⟨(861055966306497 : ℚ) / 1152921504606846976, (1023345257881809 : ℚ) / 1152921504606846976⟩, ⟨(-641344179716993 : ℚ) / 576460752303423488, (-282117507916129 : ℚ) / 288230376151711744⟩, ⟨(193529259021413 : ℚ) / 1152921504606846976, (393294411778627 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step75_accepted : step75.check = true := by
  apply step75.check_of_parts ABCFlow.Leg4Trace.Q3.step75_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState79
import ABCFlow.Leg7Data.Q1TangentState78
import ABCFlow.Leg7Trace.Q1Step78

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step78 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step78
  inputBox := box78
  outputBox := box79
  tubeBox := ![![⟨(181331655504899 : ℚ) / 1152921504606846976, (3128093580955 : ℚ) / 18014398509481984⟩, ⟨(-243672211175087 : ℚ) / 1152921504606846976, (-238873418593953 : ℚ) / 1152921504606846976⟩, ⟨(-184696336623917 : ℚ) / 1152921504606846976, (-145799607870897 : ℚ) / 1152921504606846976⟩], ![⟨(658030055220565 : ℚ) / 1152921504606846976, (770598006900911 : ℚ) / 1152921504606846976⟩, ⟨(-591921932567827 : ℚ) / 576460752303423488, (-1112256916080077 : ℚ) / 1152921504606846976⟩, ⟨(-364704837665425 : ℚ) / 1152921504606846976, (-94412328190489 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step78_accepted : step78.check = true := by
  apply step78.check_of_parts ABCFlow.Leg7Trace.Q1.step78_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1

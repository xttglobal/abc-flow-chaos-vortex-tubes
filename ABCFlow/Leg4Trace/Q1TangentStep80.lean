/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState81
import ABCFlow.Leg4Data.Q1TangentState80
import ABCFlow.Leg4Trace.Q1Step80

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step80 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step80
  inputBox := box80
  outputBox := box81
  tubeBox := ![![⟨(133988713928735 : ℚ) / 1152921504606846976, (73202029043525 : ℚ) / 576460752303423488⟩, ⟨(-108953917977597 : ℚ) / 576460752303423488, (-207970812204161 : ℚ) / 1152921504606846976⟩, ⟨(-25937618654947 : ℚ) / 144115188075855872, (-87734036670993 : ℚ) / 576460752303423488⟩], ![⟨(57024104313471 : ℚ) / 144115188075855872, (529821921795883 : ℚ) / 1152921504606846976⟩, ⟨(-118437121507669 : ℚ) / 144115188075855872, (-230864668730385 : ℚ) / 288230376151711744⟩, ⟨(-3974171791895 : ℚ) / 9007199254740992, (-370532088398523 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step80_accepted : step80.check = true := by
  apply step80.check_of_parts ABCFlow.Leg4Trace.Q1.step80_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1

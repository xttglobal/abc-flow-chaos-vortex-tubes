/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState56
import ABCFlow.Leg8Data.Q1TangentState55
import ABCFlow.Leg8Trace.Q1Step55

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step55 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step55
  inputBox := box55
  outputBox := box56
  tubeBox := ![![⟨(410182026875039 : ℚ) / 1152921504606846976, (117649053993303 : ℚ) / 288230376151711744⟩, ⟨(-398949795128903 : ℚ) / 1152921504606846976, (-341425227300631 : ℚ) / 1152921504606846976⟩, ⟨(77753178156255 : ℚ) / 288230376151711744, (179622686765171 : ℚ) / 576460752303423488⟩], ![⟨(2099747829210953 : ℚ) / 1152921504606846976, (605265224653961 : ℚ) / 288230376151711744⟩, ⟨(-2500531524997439 : ℚ) / 1152921504606846976, (-2201673342440893 : ℚ) / 1152921504606846976⟩, ⟨(360964067904113 : ℚ) / 288230376151711744, (873194993194295 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step55_accepted : step55.check = true := by
  apply step55.check_of_parts ABCFlow.Leg8Trace.Q1.step55_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1

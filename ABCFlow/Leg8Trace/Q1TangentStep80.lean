/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState81
import ABCFlow.Leg8Data.Q1TangentState80
import ABCFlow.Leg8Trace.Q1Step80

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step80 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step80
  inputBox := box80
  outputBox := box81
  tubeBox := ![![⟨(134066913744713 : ℚ) / 1152921504606846976, (73724772566347 : ℚ) / 576460752303423488⟩, ⟨(-33208846385003 : ℚ) / 144115188075855872, (-247094097366965 : ℚ) / 1152921504606846976⟩, ⟨(-281289854851539 : ℚ) / 1152921504606846976, (-244178556758761 : ℚ) / 1152921504606846976⟩], ![⟨(204465514427719 : ℚ) / 576460752303423488, (478954521482023 : ℚ) / 1152921504606846976⟩, ⟨(-1069186115518473 : ℚ) / 1152921504606846976, (-1024344127657709 : ℚ) / 1152921504606846976⟩, ⟨(-745019973756583 : ℚ) / 1152921504606846976, (-9354337383763 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step80_accepted : step80.check = true := by
  apply step80.check_of_parts ABCFlow.Leg8Trace.Q1.step80_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1

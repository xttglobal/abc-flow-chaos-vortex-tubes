/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState111
import ABCFlow.Leg8Data.Q2TangentState110
import ABCFlow.Leg8Trace.Q2Step110

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step110 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step110
  inputBox := box110
  outputBox := box111
  tubeBox := ![![⟨(16048997191891 : ℚ) / 1152921504606846976, (37385329236131 : ℚ) / 1152921504606846976⟩, ⟨(-348092572047549 : ℚ) / 1152921504606846976, (-146834931346509 : ℚ) / 576460752303423488⟩, ⟨(-417186543730811 : ℚ) / 1152921504606846976, (-368517286079437 : ℚ) / 1152921504606846976⟩], ![⟨(167904082996047 : ℚ) / 1152921504606846976, (121039821045567 : ℚ) / 576460752303423488⟩, ⟨(-1189470986496075 : ℚ) / 1152921504606846976, (-990177939824305 : ℚ) / 1152921504606846976⟩, ⟨(-1409144749371241 : ℚ) / 1152921504606846976, (-622690055353257 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step110_accepted : step110.check = true := by
  apply step110.check_of_parts ABCFlow.Leg8Trace.Q2.step110_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2

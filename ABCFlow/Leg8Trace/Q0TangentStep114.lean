/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState115
import ABCFlow.Leg8Data.Q0TangentState114
import ABCFlow.Leg8Trace.Q0Step114

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step114 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step114
  inputBox := box114
  outputBox := box115
  tubeBox := ![![⟨(88218560486421 : ℚ) / 1152921504606846976, (109587156625011 : ℚ) / 1152921504606846976⟩, ⟨(-177895774729539 : ℚ) / 1152921504606846976, (-135942401537243 : ℚ) / 1152921504606846976⟩, ⟨(-155110838681241 : ℚ) / 576460752303423488, (-145588537571181 : ℚ) / 576460752303423488⟩], ![⟨(412095242591307 : ℚ) / 1152921504606846976, (124163226157599 : ℚ) / 288230376151711744⟩, ⟨(-71136787891347 : ℚ) / 144115188075855872, (-406157338365773 : ℚ) / 1152921504606846976⟩, ⟨(-546380782528945 : ℚ) / 576460752303423488, (-1033824719397267 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step114_accepted : step114.check = true := by
  apply step114.check_of_parts ABCFlow.Leg8Trace.Q0.step114_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0

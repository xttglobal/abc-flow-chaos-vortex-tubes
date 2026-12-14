/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState25
import ABCFlow.Leg7Data.Q3TangentState24
import ABCFlow.Leg7Trace.Q3Step24

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step24 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step24
  inputBox := box24
  outputBox := box25
  tubeBox := ![![⟨(511357709309 : ℚ) / 144115188075855872, (2315452002121 : ℚ) / 576460752303423488⟩, ⟨(-360737787801 : ℚ) / 576460752303423488, (-572644968047 : ℚ) / 1152921504606846976⟩, ⟨(960298160211 : ℚ) / 288230376151711744, (1058882165989 : ℚ) / 288230376151711744⟩], ![⟨(-35316246136899 : ℚ) / 1152921504606846976, (-26966621310179 : ℚ) / 1152921504606846976⟩, ⟨(-675419709903349 : ℚ) / 1152921504606846976, (-645505064328149 : ℚ) / 1152921504606846976⟩, ⟨(-637244409660805 : ℚ) / 1152921504606846976, (-304792304547039 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step24_accepted : step24.check = true := by
  apply step24.check_of_parts ABCFlow.Leg7Trace.Q3.step24_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3

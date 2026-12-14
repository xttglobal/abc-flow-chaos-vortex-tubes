/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState77
import ABCFlow.Leg3Data.Q2TangentState76
import ABCFlow.Leg3Trace.Q2Step76

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step76 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step76
  inputBox := box76
  outputBox := box77
  tubeBox := ![![⟨(152676234793057 : ℚ) / 1152921504606846976, (84701258473795 : ℚ) / 576460752303423488⟩, ⟨(-95605520113563 : ℚ) / 576460752303423488, (-182955439391751 : ℚ) / 1152921504606846976⟩, ⟨(-113707794531969 : ℚ) / 1152921504606846976, (-82342968323399 : ℚ) / 1152921504606846976⟩], ![⟨(673225808339283 : ℚ) / 1152921504606846976, (789702404531515 : ℚ) / 1152921504606846976⟩, ⟨(-278867736976367 : ℚ) / 288230376151711744, (-256205187793387 : ℚ) / 288230376151711744⟩, ⟨(-174319134691999 : ℚ) / 1152921504606846976, (-6612918699591 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step76_accepted : step76.check = true := by
  apply step76.check_of_parts ABCFlow.Leg3Trace.Q2.step76_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2

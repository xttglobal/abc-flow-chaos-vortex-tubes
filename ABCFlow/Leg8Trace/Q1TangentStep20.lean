/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState21
import ABCFlow.Leg8Data.Q1TangentState20
import ABCFlow.Leg8Trace.Q1Step20

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step20 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step20
  inputBox := box20
  outputBox := box21
  tubeBox := ![![⟨(2657825748297 : ℚ) / 1152921504606846976, (1507336286411 : ℚ) / 576460752303423488⟩, ⟨(-183217121325 : ℚ) / 576460752303423488, (-172706673783 : ℚ) / 576460752303423488⟩, ⟨(705961102429 : ℚ) / 288230376151711744, (1550235732615 : ℚ) / 576460752303423488⟩], ![⟨(-18309582741487 : ℚ) / 288230376151711744, (-61543874120881 : ℚ) / 1152921504606846976⟩, ⟨(-542695128928115 : ℚ) / 1152921504606846976, (-128674282683047 : ℚ) / 288230376151711744⟩, ⟨(-507839958538705 : ℚ) / 1152921504606846976, (-120156664363925 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step20_accepted : step20.check = true := by
  apply step20.check_of_parts ABCFlow.Leg8Trace.Q1.step20_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState33
import ABCFlow.Leg8Data.Q1TangentState32
import ABCFlow.Leg8Trace.Q1Step32

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step32 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step32
  inputBox := box32
  outputBox := box33
  tubeBox := ![![⟨(3128638781149 : ℚ) / 288230376151711744, (3598716413955 : ℚ) / 288230376151711744⟩, ⟨(-5485065218243 : ℚ) / 1152921504606846976, (-2197609953297 : ℚ) / 576460752303423488⟩, ⟨(9526835650999 : ℚ) / 1152921504606846976, (167436067831 : ℚ) / 18014398509481984⟩], ![⟨(7891902730389 : ℚ) / 288230376151711744, (10692643089767 : ℚ) / 288230376151711744⟩, ⟨(-788496105233901 : ℚ) / 1152921504606846976, (-194000209602925 : ℚ) / 288230376151711744⟩, ⟨(-697347040383129 : ℚ) / 1152921504606846976, (-173513838967781 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step32_accepted : step32.check = true := by
  apply step32.check_of_parts ABCFlow.Leg8Trace.Q1.step32_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState25
import ABCFlow.Leg6Data.Q3TangentState24
import ABCFlow.Leg6Trace.Q3Step24

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step24 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step24
  inputBox := box24
  outputBox := box25
  tubeBox := ![![⟨(-12350258155805 : ℚ) / 1152921504606846976, (-2554352904097 : ℚ) / 288230376151711744⟩, ⟨(-17465783717111 : ℚ) / 576460752303423488, (-4089262960621 : ℚ) / 144115188075855872⟩, ⟨(-401374462471 : ℚ) / 36028797018963968, (-5325200512051 : ℚ) / 576460752303423488⟩], ![⟨(-288530001640339 : ℚ) / 1152921504606846976, (-268028006965235 : ℚ) / 1152921504606846976⟩, ⟨(708341807596165 : ℚ) / 1152921504606846976, (801729704249325 : ℚ) / 1152921504606846976⟩, ⟨(904690927850151 : ℚ) / 1152921504606846976, (1008435696097493 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step24_accepted : step24.check = true := by
  apply step24.check_of_parts ABCFlow.Leg6Trace.Q3.step24_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

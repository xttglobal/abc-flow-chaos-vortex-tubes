/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState25
import ABCFlow.Leg8Data.Q1TangentState24
import ABCFlow.Leg8Trace.Q1Step24

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step24 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step24
  inputBox := box24
  outputBox := box25
  tubeBox := ![![⟨(2189509572269 : ℚ) / 576460752303423488, (620781220297 : ℚ) / 144115188075855872⟩, ⟨(-388066497603 : ℚ) / 576460752303423488, (-301481369237 : ℚ) / 576460752303423488⟩, ⟨(4131314254247 : ℚ) / 1152921504606846976, (2278596621095 : ℚ) / 576460752303423488⟩], ![⟨(-35297180956095 : ℚ) / 1152921504606846976, (-6706444560413 : ℚ) / 288230376151711744⟩, ⟨(-162341342177895 : ℚ) / 288230376151711744, (-622744822972465 : ℚ) / 1152921504606846976⟩, ⟨(-607145646677439 : ℚ) / 1152921504606846976, (-582538487254221 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step24_accepted : step24.check = true := by
  apply step24.check_of_parts ABCFlow.Leg8Trace.Q1.step24_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1

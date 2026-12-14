/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState76
import ABCFlow.Leg8Data.Q1TangentState75
import ABCFlow.Leg8Trace.Q1Step75

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step75 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step75
  inputBox := box75
  outputBox := box76
  tubeBox := ![![⟨(50565768518785 : ℚ) / 288230376151711744, (226225321303529 : ℚ) / 1152921504606846976⟩, ⟨(-15153739871253 : ℚ) / 72057594037927936, (-226687584403927 : ℚ) / 1152921504606846976⟩, ⟨(-26175320930185 : ℚ) / 288230376151711744, (-8007892695291 : ℚ) / 144115188075855872⟩], ![⟨(192440973425183 : ℚ) / 288230376151711744, (908071075830461 : ℚ) / 1152921504606846976⟩, ⟨(-606437942164647 : ℚ) / 576460752303423488, (-546441035709131 : ℚ) / 576460752303423488⟩, ⟨(-7476144240611 : ℚ) / 288230376151711744, (38642412594581 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step75_accepted : step75.check = true := by
  apply step75.check_of_parts ABCFlow.Leg8Trace.Q1.step75_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1

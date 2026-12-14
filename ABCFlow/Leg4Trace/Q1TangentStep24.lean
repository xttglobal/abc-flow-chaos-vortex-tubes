/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState25
import ABCFlow.Leg4Data.Q1TangentState24
import ABCFlow.Leg4Trace.Q1Step24

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step24 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step24
  inputBox := box24
  outputBox := box25
  tubeBox := ![![⟨(841117186275 : ℚ) / 288230376151711744, (1908370481817 : ℚ) / 576460752303423488⟩, ⟨(-605167466491 : ℚ) / 1152921504606846976, (-470571475863 : ℚ) / 1152921504606846976⟩, ⟨(792118721289 : ℚ) / 288230376151711744, (1748063685273 : ℚ) / 576460752303423488⟩], ![⟨(-38752574010995 : ℚ) / 1152921504606846976, (-15353780408601 : ℚ) / 576460752303423488⟩, ⟨(-645755397699333 : ℚ) / 1152921504606846976, (-619648585062575 : ℚ) / 1152921504606846976⟩, ⟨(-151845583250703 : ℚ) / 288230376151711744, (-582798234321283 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step24_accepted : step24.check = true := by
  apply step24.check_of_parts ABCFlow.Leg4Trace.Q1.step24_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1

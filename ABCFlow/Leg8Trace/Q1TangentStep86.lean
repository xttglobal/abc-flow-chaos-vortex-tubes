/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState87
import ABCFlow.Leg8Data.Q1TangentState86
import ABCFlow.Leg8Trace.Q1Step86

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step86 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step86
  inputBox := box86
  outputBox := box87
  tubeBox := ![![⟨(30265714836719 : ℚ) / 1152921504606846976, (13613643115651 : ℚ) / 288230376151711744⟩, ⟨(-129480184821305 : ℚ) / 288230376151711744, (-113652344408663 : ℚ) / 288230376151711744⟩, ⟨(-143324487631203 : ℚ) / 288230376151711744, (-31899135119577 : ℚ) / 72057594037927936⟩], ![⟨(11441166766221 : ℚ) / 576460752303423488, (26459062806787 : ℚ) / 288230376151711744⟩, ⟨(-1835598669588291 : ℚ) / 1152921504606846976, (-811363602488069 : ℚ) / 576460752303423488⟩, ⟨(-223597097091305 : ℚ) / 144115188075855872, (-780034144997921 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step86_accepted : step86.check = true := by
  apply step86.check_of_parts ABCFlow.Leg8Trace.Q1.step86_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1

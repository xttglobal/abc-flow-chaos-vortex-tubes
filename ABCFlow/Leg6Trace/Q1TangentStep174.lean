/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState175
import ABCFlow.Leg6Data.Q1TangentState174
import ABCFlow.Leg6Trace.Q1Step174

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step174 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step174
  inputBox := box174
  outputBox := box175
  tubeBox := ![![⟨(-60481772620407 : ℚ) / 576460752303423488, (-92208405349927 : ℚ) / 1152921504606846976⟩, ⟨(66365881291387 : ℚ) / 288230376151711744, (165576667512443 : ℚ) / 576460752303423488⟩, ⟨(208610609076859 : ℚ) / 576460752303423488, (462185221165225 : ℚ) / 1152921504606846976⟩], ![⟨(434866559342323 : ℚ) / 1152921504606846976, (8169012698439 : ℚ) / 18014398509481984⟩, ⟨(-426639404458375 : ℚ) / 576460752303423488, (-650247314350713 : ℚ) / 1152921504606846976⟩, ⟨(-578235694898029 : ℚ) / 576460752303423488, (-516871883534049 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step174_accepted : step174.check = true := by
  apply step174.check_of_parts ABCFlow.Leg6Trace.Q1.step174_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

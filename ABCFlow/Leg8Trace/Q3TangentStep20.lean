/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState21
import ABCFlow.Leg8Data.Q3TangentState20
import ABCFlow.Leg8Trace.Q3Step20

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step20 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step20
  inputBox := box20
  outputBox := box21
  tubeBox := ![![⟨(2657093602389 : ℚ) / 1152921504606846976, (3013756279243 : ℚ) / 1152921504606846976⟩, ⟨(-366599031355 : ℚ) / 1152921504606846976, (-345505868347 : ℚ) / 1152921504606846976⟩, ⟨(2822864565391 : ℚ) / 1152921504606846976, (3099371838557 : ℚ) / 1152921504606846976⟩], ![⟨(-73158107215413 : ℚ) / 1152921504606846976, (-15364236176699 : ℚ) / 288230376151711744⟩, ⟨(-542935661398803 : ℚ) / 1152921504606846976, (-128724893504035 : ℚ) / 288230376151711744⟩, ⟨(-508074717330453 : ℚ) / 1152921504606846976, (-480836997306839 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step20_accepted : step20.check = true := by
  apply step20.check_of_parts ABCFlow.Leg8Trace.Q3.step20_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3

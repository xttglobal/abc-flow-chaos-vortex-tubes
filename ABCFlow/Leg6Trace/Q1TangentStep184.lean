/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState185
import ABCFlow.Leg6Data.Q1TangentState184
import ABCFlow.Leg6Trace.Q1Step184

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step184 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step184
  inputBox := box184
  outputBox := box185
  tubeBox := ![![⟨(-294030646613745 : ℚ) / 576460752303423488, (-475828197999621 : ℚ) / 1152921504606846976⟩, ⟨(-186516655918181 : ℚ) / 576460752303423488, (-32474302888971 : ℚ) / 144115188075855872⟩, ⟨(587760497431641 : ℚ) / 1152921504606846976, (699110723192059 : ℚ) / 1152921504606846976⟩], ![⟨(1519143912322521 : ℚ) / 1152921504606846976, (1940005927236495 : ℚ) / 1152921504606846976⟩, ⟨(459164125111765 : ℚ) / 576460752303423488, (1331713502477837 : ℚ) / 1152921504606846976⟩, ⟨(-552773668131069 : ℚ) / 288230376151711744, (-1760057134316605 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step184_accepted : step184.check = true := by
  apply step184.check_of_parts ABCFlow.Leg6Trace.Q1.step184_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

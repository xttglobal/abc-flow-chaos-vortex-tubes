/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState101
import ABCFlow.Leg6Data.Q1TangentState100
import ABCFlow.Leg6Trace.Q1Step100

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step100 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step100
  inputBox := box100
  outputBox := box101
  tubeBox := ![![⟨(-14538347421605 : ℚ) / 288230376151711744, (-50098081340321 : ℚ) / 1152921504606846976⟩, ⟨(-33673024033495 : ℚ) / 1152921504606846976, (-26349478017861 : ℚ) / 1152921504606846976⟩, ⟨(-95503349408929 : ℚ) / 1152921504606846976, (-91815713751431 : ℚ) / 1152921504606846976⟩], ![⟨(47138672567637 : ℚ) / 288230376151711744, (224365610551617 : ℚ) / 1152921504606846976⟩, ⟨(-135542298945115 : ℚ) / 144115188075855872, (-134858891091025 : ℚ) / 144115188075855872⟩, ⟨(-408147996239875 : ℚ) / 576460752303423488, (-191453067979777 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step100_accepted : step100.check = true := by
  apply step100.check_of_parts ABCFlow.Leg6Trace.Q1.step100_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

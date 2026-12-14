/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState92
import ABCFlow.Leg8Data.Q1TangentState91
import ABCFlow.Leg8Trace.Q1Step91

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step91 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step91
  inputBox := box91
  outputBox := box92
  tubeBox := ![![⟨(-133339504111155 : ℚ) / 1152921504606846976, (-47267878003513 : ℚ) / 576460752303423488⟩, ⟨(-963331050750067 : ℚ) / 1152921504606846976, (-857913289014987 : ℚ) / 1152921504606846976⟩, ⟨(-125049255754623 : ℚ) / 144115188075855872, (-898780743837693 : ℚ) / 1152921504606846976⟩], ![⟨(-489109425537901 : ℚ) / 1152921504606846976, (-369155197072479 : ℚ) / 1152921504606846976⟩, ⟨(-1648782515797301 : ℚ) / 576460752303423488, (-732977505712921 : ℚ) / 288230376151711744⟩, ⟨(-3249426776141467 : ℚ) / 1152921504606846976, (-2886090741065957 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step91_accepted : step91.check = true := by
  apply step91.check_of_parts ABCFlow.Leg8Trace.Q1.step91_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1

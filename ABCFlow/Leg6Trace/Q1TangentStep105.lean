/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState106
import ABCFlow.Leg6Data.Q1TangentState105
import ABCFlow.Leg6Trace.Q1Step105

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step105 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step105
  inputBox := box105
  outputBox := box106
  tubeBox := ![![⟨(-61990679219757 : ℚ) / 576460752303423488, (-52924029374855 : ℚ) / 576460752303423488⟩, ⟨(4065480762705 : ℚ) / 288230376151711744, (32324535476361 : ℚ) / 1152921504606846976⟩, ⟨(-130096471343483 : ℚ) / 1152921504606846976, (-119743397142967 : ℚ) / 1152921504606846976⟩], ![⟨(107294536181985 : ℚ) / 288230376151711744, (127509587035411 : ℚ) / 288230376151711744⟩, ⟨(-582441621223251 : ℚ) / 576460752303423488, (-282423694302157 : ℚ) / 288230376151711744⟩, ⟨(-487486537980945 : ℚ) / 1152921504606846976, (-386034715109245 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step105_accepted : step105.check = true := by
  apply step105.check_of_parts ABCFlow.Leg6Trace.Q1.step105_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

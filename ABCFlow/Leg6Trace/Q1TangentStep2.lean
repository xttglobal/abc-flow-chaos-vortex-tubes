/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState3
import ABCFlow.Leg6Trace.Q1TangentStep1
import ABCFlow.Leg6Trace.Q1Step2

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step2 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step2
  inputBox := box2
  outputBox := box3
  tubeBox := ![![⟨(-3117663066193 : ℚ) / 288230376151711744, (-12345898412229 : ℚ) / 1152921504606846976⟩, ⟨(-4132662522395 : ℚ) / 1152921504606846976, (-337703124841 : ℚ) / 144115188075855872⟩, ⟨(288361104093 : ℚ) / 576460752303423488, (867592555907 : ℚ) / 1152921504606846976⟩], ![⟨(-5214938341177 : ℚ) / 1152921504606846976, (-608303519883 : ℚ) / 288230376151711744⟩, ⟨(104237499409897 : ℚ) / 1152921504606846976, (13128345558099 : ℚ) / 144115188075855872⟩, ⟨(12991293997553 : ℚ) / 576460752303423488, (19607592726759 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step2_accepted : step2.check = true := by
  apply step2.check_of_parts ABCFlow.Leg6Trace.Q1.step2_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

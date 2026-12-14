/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState15
import ABCFlow.Leg6Data.Q2TangentState14
import ABCFlow.Leg6Trace.Q2Step14

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step14 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step14
  inputBox := box14
  outputBox := box15
  tubeBox := ![![⟨(-4398241769201 : ℚ) / 288230376151711744, (-2140891433297 : ℚ) / 144115188075855872⟩, ⟨(-2268735533723 : ℚ) / 144115188075855872, (-16946275977181 : ℚ) / 1152921504606846976⟩, ⟨(284261085111 : ℚ) / 1152921504606846976, (339812183409 : ℚ) / 576460752303423488⟩], ![⟨(-25028143432015 : ℚ) / 288230376151711744, (-21675277237037 : ℚ) / 288230376151711744⟩, ⟨(99521247418107 : ℚ) / 576460752303423488, (221829223510415 : ℚ) / 1152921504606846976⟩, ⟨(257633757640433 : ℚ) / 1152921504606846976, (146543778912967 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step14_accepted : step14.check = true := by
  apply step14.check_of_parts ABCFlow.Leg6Trace.Q2.step14_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2

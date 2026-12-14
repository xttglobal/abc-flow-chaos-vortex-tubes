/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState100
import ABCFlow.Leg6Data.Q1TangentState99
import ABCFlow.Leg6Trace.Q1Step99

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step99 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step99
  inputBox := box99
  outputBox := box100
  tubeBox := ![![⟨(-50275276826377 : ℚ) / 1152921504606846976, (-21717594803421 : ℚ) / 576460752303423488⟩, ⟨(-39652146337955 : ℚ) / 1152921504606846976, (-33446210821429 : ℚ) / 1152921504606846976⟩, ⟨(-45956069058183 : ℚ) / 576460752303423488, (-88809062752597 : ℚ) / 1152921504606846976⟩], ![⟨(159598376984657 : ℚ) / 1152921504606846976, (190196978343545 : ℚ) / 1152921504606846976⟩, ⟨(-1081841628784705 : ℚ) / 1152921504606846976, (-269400145763217 : ℚ) / 288230376151711744⟩, ⟨(-53524780843253 : ℚ) / 72057594037927936, (-50874014368123 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step99_accepted : step99.check = true := by
  apply step99.check_of_parts ABCFlow.Leg6Trace.Q1.step99_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

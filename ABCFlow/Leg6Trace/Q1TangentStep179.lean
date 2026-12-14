/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState180
import ABCFlow.Leg6Data.Q1TangentState179
import ABCFlow.Leg6Trace.Q1Step179

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step179 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step179
  inputBox := box179
  outputBox := box180
  tubeBox := ![![⟨(-138308459639145 : ℚ) / 576460752303423488, (-222410519348391 : ℚ) / 1152921504606846976⟩, ⟨(136886695389 : ℚ) / 288230376151711744, (70096868608419 : ℚ) / 1152921504606846976⟩, ⟨(401926215706131 : ℚ) / 1152921504606846976, (438383506837951 : ℚ) / 1152921504606846976⟩], ![⟨(769201746550423 : ℚ) / 1152921504606846976, (966618328484119 : ℚ) / 1152921504606846976⟩, ⟨(-99324273023597 : ℚ) / 1152921504606846976, (34297168514059 : ℚ) / 288230376151711744⟩, ⟨(-634229222315651 : ℚ) / 576460752303423488, (-545379275268775 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step179_accepted : step179.check = true := by
  apply step179.check_of_parts ABCFlow.Leg6Trace.Q1.step179_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

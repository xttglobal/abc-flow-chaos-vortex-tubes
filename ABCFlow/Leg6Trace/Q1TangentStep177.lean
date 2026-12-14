/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState178
import ABCFlow.Leg6Data.Q1TangentState177
import ABCFlow.Leg6Trace.Q1Step177

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step177 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step177
  inputBox := box177
  outputBox := box178
  tubeBox := ![![⟨(-203295695345351 : ℚ) / 1152921504606846976, (-163493045408549 : ℚ) / 1152921504606846976⟩, ⟨(110876258359473 : ℚ) / 1152921504606846976, (175354270867361 : ℚ) / 1152921504606846976⟩, ⟨(97756091583841 : ℚ) / 288230376151711744, (51560230530873 : ℚ) / 144115188075855872⟩], ![⟨(611116363071133 : ℚ) / 1152921504606846976, (749013645461447 : ℚ) / 1152921504606846976⟩, ⟨(-207212140922461 : ℚ) / 576460752303423488, (-24684374412803 : ℚ) / 144115188075855872⟩, ⟨(-1120957126847667 : ℚ) / 1152921504606846976, (-31940783414647 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step177_accepted : step177.check = true := by
  apply step177.check_of_parts ABCFlow.Leg6Trace.Q1.step177_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

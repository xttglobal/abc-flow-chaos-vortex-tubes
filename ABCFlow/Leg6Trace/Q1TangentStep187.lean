/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState188
import ABCFlow.Leg6Data.Q1TangentState187
import ABCFlow.Leg6Trace.Q1Step187

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step187 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step187
  inputBox := box187
  outputBox := box188
  tubeBox := ![![⟨(-897335155626513 : ℚ) / 1152921504606846976, (-185023788137827 : ℚ) / 288230376151711744⟩, ⟨(-688176544856229 : ℚ) / 1152921504606846976, (-67464984826291 : ℚ) / 144115188075855872⟩, ⟨(52143660287787 : ℚ) / 72057594037927936, (247973498919003 : ℚ) / 288230376151711744⟩], ![⟨(1166357366371795 : ℚ) / 576460752303423488, (2930483925157107 : ℚ) / 1152921504606846976⟩, ⟨(1799217000039977 : ℚ) / 1152921504606846976, (2357346152915809 : ℚ) / 1152921504606846976⟩, ⟨(-3208108222357741 : ℚ) / 1152921504606846976, (-2579059265834009 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step187_accepted : step187.check = true := by
  apply step187.check_of_parts ABCFlow.Leg6Trace.Q1.step187_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

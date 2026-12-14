/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState170
import ABCFlow.Leg6Data.Q1TangentState169
import ABCFlow.Leg6Trace.Q1Step169

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step169 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step169
  inputBox := box169
  outputBox := box170
  tubeBox := ![![⟨(605710087633 : ℚ) / 1152921504606846976, (37512571306451 : ℚ) / 1152921504606846976⟩, ⟨(71189128043213 : ℚ) / 144115188075855872, (671156444670135 : ℚ) / 1152921504606846976⟩, ⟨(40145346137397 : ℚ) / 72057594037927936, (745773365954015 : ℚ) / 1152921504606846976⟩], ![⟨(128905618945163 : ℚ) / 1152921504606846976, (229080240642487 : ℚ) / 1152921504606846976⟩, ⟨(-1746133201528717 : ℚ) / 1152921504606846976, (-729854667067759 : ℚ) / 576460752303423488⟩, ⟨(-887653758735985 : ℚ) / 576460752303423488, (-187705898100803 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step169_accepted : step169.check = true := by
  apply step169.check_of_parts ABCFlow.Leg6Trace.Q1.step169_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

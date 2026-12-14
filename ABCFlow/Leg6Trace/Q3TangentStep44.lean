/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState45
import ABCFlow.Leg6Data.Q3TangentState44
import ABCFlow.Leg6Trace.Q3Step44

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step44 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step44
  inputBox := box44
  outputBox := box45
  tubeBox := ![![⟨(5566258255823 : ℚ) / 576460752303423488, (3145180516733 : ℚ) / 288230376151711744⟩, ⟨(-11572472094667 : ℚ) / 576460752303423488, (-717413852733 : ℚ) / 36028797018963968⟩, ⟨(1308861913375 : ℚ) / 144115188075855872, (1526262063027 : ℚ) / 144115188075855872⟩], ![⟨(174225452732757 : ℚ) / 1152921504606846976, (44528907913755 : ℚ) / 288230376151711744⟩, ⟨(9572853475561 : ℚ) / 144115188075855872, (129457368684725 : ℚ) / 1152921504606846976⟩, ⟨(263198983576597 : ℚ) / 576460752303423488, (556351202014397 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step44_accepted : step44.check = true := by
  apply step44.check_of_parts ABCFlow.Leg6Trace.Q3.step44_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

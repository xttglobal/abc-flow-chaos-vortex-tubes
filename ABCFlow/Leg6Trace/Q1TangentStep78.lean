/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState79
import ABCFlow.Leg6Data.Q1TangentState78
import ABCFlow.Leg6Trace.Q1Step78

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step78 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step78
  inputBox := box78
  outputBox := box79
  tubeBox := ![![⟨(-32773755639101 : ℚ) / 1152921504606846976, (-27595423072259 : ℚ) / 1152921504606846976⟩, ⟨(-66134965345745 : ℚ) / 1152921504606846976, (-3910380054561 : ℚ) / 72057594037927936⟩, ⟨(-20113257106023 : ℚ) / 1152921504606846976, (-12290600132053 : ℚ) / 1152921504606846976⟩], ![⟨(-122140037513063 : ℚ) / 576460752303423488, (-48473465127123 : ℚ) / 288230376151711744⟩, ⟨(-211575694828895 : ℚ) / 288230376151711744, (-824980172093327 : ℚ) / 1152921504606846976⟩, ⟨(-184143193996781 : ℚ) / 576460752303423488, (-279767341431391 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step78_accepted : step78.check = true := by
  apply step78.check_of_parts ABCFlow.Leg6Trace.Q1.step78_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

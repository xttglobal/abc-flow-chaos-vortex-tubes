/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState22
import ABCFlow.Leg6Data.Q1TangentState21
import ABCFlow.Leg6Trace.Q1Step21

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step21 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step21
  inputBox := box21
  outputBox := box22
  tubeBox := ![![⟨(-129407314501 : ℚ) / 9007199254740992, (-15506470711149 : ℚ) / 1152921504606846976⟩, ⟨(-28649275303613 : ℚ) / 1152921504606846976, (-26810365029391 : ℚ) / 1152921504606846976⟩, ⟨(-6795161819639 : ℚ) / 1152921504606846976, (-323022270495 : ℚ) / 72057594037927936⟩], ![⟨(-114404293437561 : ℚ) / 576460752303423488, (-207308947421257 : ℚ) / 1152921504606846976⟩, ⟨(475026166998559 : ℚ) / 1152921504606846976, (272181469802581 : ℚ) / 576460752303423488⟩, ⟨(19739457446141 : ℚ) / 36028797018963968, (715336392597693 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step21_accepted : step21.check = true := by
  apply step21.check_of_parts ABCFlow.Leg6Trace.Q1.step21_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

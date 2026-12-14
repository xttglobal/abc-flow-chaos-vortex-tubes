/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState157
import ABCFlow.Leg6Data.Q1TangentState156
import ABCFlow.Leg6Trace.Q1Step156

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step156 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step156
  inputBox := box156
  outputBox := box157
  tubeBox := ![![⟨(21833588719109 : ℚ) / 72057594037927936, (393530528614917 : ℚ) / 1152921504606846976⟩, ⟨(937425572482957 : ℚ) / 576460752303423488, (1993126534770759 : ℚ) / 1152921504606846976⟩, ⟨(972097741848105 : ℚ) / 576460752303423488, (517083016540953 : ℚ) / 288230376151711744⟩], ![⟨(-937655938691257 : ℚ) / 1152921504606846976, (-847222602726991 : ℚ) / 1152921504606846976⟩, ⟨(-5007621955194013 : ℚ) / 1152921504606846976, (-1162994006921571 : ℚ) / 288230376151711744⟩, ⟨(-2454835755567165 : ℚ) / 576460752303423488, (-1131537014969767 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step156_accepted : step156.check = true := by
  apply step156.check_of_parts ABCFlow.Leg6Trace.Q1.step156_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

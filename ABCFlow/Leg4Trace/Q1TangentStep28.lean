/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState29
import ABCFlow.Leg4Data.Q1TangentState28
import ABCFlow.Leg4Trace.Q1Step28

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step28 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step28
  inputBox := box28
  outputBox := box29
  tubeBox := ![![⟨(350917891045 : ℚ) / 72057594037927936, (6410376014471 : ℚ) / 1152921504606846976⟩, ⟨(-844761552161 : ℚ) / 576460752303423488, (-1315767187743 : ℚ) / 1152921504606846976⟩, ⟨(4733772764565 : ℚ) / 1152921504606846976, (5259592027585 : ℚ) / 1152921504606846976⟩], ![⟨(-4910761173703 : ℚ) / 576460752303423488, (-2592863071573 : ℚ) / 1152921504606846976⟩, ⟨(-729036286644685 : ℚ) / 1152921504606846976, (-708721611846983 : ℚ) / 1152921504606846976⟩, ⟨(-678743901279343 : ℚ) / 1152921504606846976, (-165430754909815 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step28_accepted : step28.check = true := by
  apply step28.check_of_parts ABCFlow.Leg4Trace.Q1.step28_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1

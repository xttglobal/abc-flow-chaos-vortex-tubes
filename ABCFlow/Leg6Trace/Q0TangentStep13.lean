/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState14
import ABCFlow.Leg6Data.Q0TangentState13
import ABCFlow.Leg6Trace.Q0Step13

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step13 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step13
  inputBox := box13
  outputBox := box14
  tubeBox := ![![⟨(-17199266390131 : ℚ) / 1152921504606846976, (-4171710149501 : ℚ) / 288230376151711744⟩, ⟨(-2118381319593 : ℚ) / 144115188075855872, (-15778615000383 : ℚ) / 1152921504606846976⟩, ⟨(679533742811 : ℚ) / 1152921504606846976, (490014122335 : ℚ) / 576460752303423488⟩], ![⟨(-86702170255841 : ℚ) / 1152921504606846976, (-18628017205489 : ℚ) / 288230376151711744⟩, ⟨(179873384142823 : ℚ) / 1152921504606846976, (99519275928835 : ℚ) / 576460752303423488⟩, ⟨(226314286518633 : ℚ) / 1152921504606846976, (257630969877801 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step13_accepted : step13.check = true := by
  apply step13.check_of_parts ABCFlow.Leg6Trace.Q0.step13_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

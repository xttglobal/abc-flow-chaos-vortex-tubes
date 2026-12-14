/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState39
import ABCFlow.Leg6Data.Q1TangentState38
import ABCFlow.Leg6Trace.Q1Step38

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step38 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step38
  inputBox := box38
  outputBox := box39
  tubeBox := ![![⟨(16104618014781 : ℚ) / 1152921504606846976, (1025963945131 : ℚ) / 72057594037927936⟩, ⟨(-28990407146047 : ℚ) / 1152921504606846976, (-26970415590321 : ℚ) / 1152921504606846976⟩, ⟨(-1605921655361 : ℚ) / 1152921504606846976, (995046260017 : ℚ) / 1152921504606846976⟩], ![⟨(33277363437613 : ℚ) / 576460752303423488, (105395426075441 : ℚ) / 1152921504606846976⟩, ⟨(445290554989999 : ℚ) / 1152921504606846976, (539544065496819 : ℚ) / 1152921504606846976⟩, ⟨(767756215570129 : ℚ) / 1152921504606846976, (844068523324449 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step38_accepted : step38.check = true := by
  apply step38.check_of_parts ABCFlow.Leg6Trace.Q1.step38_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

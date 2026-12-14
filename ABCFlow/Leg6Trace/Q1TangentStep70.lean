/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState71
import ABCFlow.Leg6Data.Q1TangentState70
import ABCFlow.Leg6Trace.Q1Step70

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step70 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step70
  inputBox := box70
  outputBox := box71
  tubeBox := ![![⟨(-100288192587013 : ℚ) / 1152921504606846976, (-88810738823215 : ℚ) / 1152921504606846976⟩, ⟨(-125918286162557 : ℚ) / 1152921504606846976, (-57218297522481 : ℚ) / 576460752303423488⟩, ⟨(30402086388351 : ℚ) / 576460752303423488, (37377768510723 : ℚ) / 576460752303423488⟩], ![⟨(-875631559201627 : ℚ) / 1152921504606846976, (-384037481310273 : ℚ) / 576460752303423488⟩, ⟨(-1327583796824379 : ℚ) / 1152921504606846976, (-38309420377197 : ℚ) / 36028797018963968⟩, ⟨(260684205162551 : ℚ) / 576460752303423488, (336419690625533 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step70_accepted : step70.check = true := by
  apply step70.check_of_parts ABCFlow.Leg6Trace.Q1.step70_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

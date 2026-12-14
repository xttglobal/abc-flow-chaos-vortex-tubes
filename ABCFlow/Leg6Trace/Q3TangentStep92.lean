/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState93
import ABCFlow.Leg6Data.Q3TangentState92
import ABCFlow.Leg6Trace.Q3Step92

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step92 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step92
  inputBox := box92
  outputBox := box93
  tubeBox := ![![⟨(-10220703434363 : ℚ) / 576460752303423488, (-4624508876039 : ℚ) / 288230376151711744⟩, ⟨(-59671789348959 : ℚ) / 1152921504606846976, (-3657217847685 : ℚ) / 72057594037927936⟩, ⟨(-75494810793061 : ℚ) / 1152921504606846976, (-36472227419529 : ℚ) / 576460752303423488⟩], ![⟨(38469285289181 : ℚ) / 1152921504606846976, (12808984313903 : ℚ) / 288230376151711744⟩, ⟨(-525450665498845 : ℚ) / 576460752303423488, (-1033069793368075 : ℚ) / 1152921504606846976⟩, ⟨(-950220158795135 : ℚ) / 1152921504606846976, (-934316496638463 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step92_accepted : step92.check = true := by
  apply step92.check_of_parts ABCFlow.Leg6Trace.Q3.step92_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

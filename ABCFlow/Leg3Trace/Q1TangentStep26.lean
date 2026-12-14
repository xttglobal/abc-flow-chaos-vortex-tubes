/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState27
import ABCFlow.Leg3Data.Q1TangentState26
import ABCFlow.Leg3Trace.Q1Step26

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step26 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step26
  inputBox := box26
  outputBox := box27
  tubeBox := ![![⟨(2302039273297 : ℚ) / 576460752303423488, (5237435179039 : ℚ) / 1152921504606846976⟩, ⟨(-1074652418577 : ℚ) / 1152921504606846976, (-412851441681 : ℚ) / 576460752303423488⟩, ⟨(4109216688693 : ℚ) / 1152921504606846976, (2272906600869 : ℚ) / 576460752303423488⟩], ![⟨(-1238805725397 : ℚ) / 72057594037927936, (-12009069450937 : ℚ) / 1152921504606846976⟩, ⟨(-692484833739751 : ℚ) / 1152921504606846976, (-668472806016211 : ℚ) / 1152921504606846976⟩, ⟨(-161039293037503 : ℚ) / 288230376151711744, (-622976953720605 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step26_accepted : step26.check = true := by
  apply step26.check_of_parts ABCFlow.Leg3Trace.Q1.step26_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1

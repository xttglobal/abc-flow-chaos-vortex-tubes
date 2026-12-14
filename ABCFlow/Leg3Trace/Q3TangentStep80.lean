/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState81
import ABCFlow.Leg3Data.Q3TangentState80
import ABCFlow.Leg3Trace.Q3Step80

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step80 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step80
  inputBox := box80
  outputBox := box81
  tubeBox := ![![⟨(55279469114589 : ℚ) / 576460752303423488, (60708778957799 : ℚ) / 576460752303423488⟩, ⟨(-217015382489365 : ℚ) / 1152921504606846976, (-12630228679597 : ℚ) / 72057594037927936⟩, ⟨(-229126257181673 : ℚ) / 1152921504606846976, (-49698801849113 : ℚ) / 288230376151711744⟩], ![⟨(205152718111459 : ℚ) / 576460752303423488, (239653442377189 : ℚ) / 576460752303423488⟩, ⟨(-1056019445977801 : ℚ) / 1152921504606846976, (-506556195481093 : ℚ) / 576460752303423488⟩, ⟨(-732635165632763 : ℚ) / 1152921504606846976, (-588071677403777 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step80_accepted : step80.check = true := by
  apply step80.check_of_parts ABCFlow.Leg3Trace.Q3.step80_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3

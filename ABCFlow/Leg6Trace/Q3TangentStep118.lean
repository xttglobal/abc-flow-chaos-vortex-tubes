/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState119
import ABCFlow.Leg6Data.Q3TangentState118
import ABCFlow.Leg6Trace.Q3Step118

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step118 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step118
  inputBox := box118
  outputBox := box119
  tubeBox := ![![⟨(-412821536657131 : ℚ) / 576460752303423488, (-367669994539309 : ℚ) / 576460752303423488⟩, ⟨(600227138524373 : ℚ) / 1152921504606846976, (172645800896091 : ℚ) / 288230376151711744⟩, ⟨(-633836400703399 : ℚ) / 1152921504606846976, (-282905107355781 : ℚ) / 576460752303423488⟩], ![⟨(1622498221079271 : ℚ) / 576460752303423488, (916706317544953 : ℚ) / 288230376151711744⟩, ⟨(-1916246479955489 : ℚ) / 576460752303423488, (-3418917229171313 : ℚ) / 1152921504606846976⟩, ⟨(1202970674429675 : ℚ) / 576460752303423488, (2809236502309693 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step118_accepted : step118.check = true := by
  apply step118.check_of_parts ABCFlow.Leg6Trace.Q3.step118_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

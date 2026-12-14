/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState41
import ABCFlow.Leg8Data.Q2TangentState40
import ABCFlow.Leg8Trace.Q2Step40

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step40 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step40
  inputBox := box40
  outputBox := box41
  tubeBox := ![![⟨(40131697426231 : ℚ) / 1152921504606846976, (23387811744215 : ℚ) / 576460752303423488⟩, ⟨(-13674337671073 : ℚ) / 576460752303423488, (-11290009166571 : ℚ) / 576460752303423488⟩, ⟨(27442673131743 : ℚ) / 1152921504606846976, (31948977951423 : ℚ) / 1152921504606846976⟩], ![⟨(179377365316919 : ℚ) / 1152921504606846976, (214184201621391 : ℚ) / 1152921504606846976⟩, ⟨(-822199980278673 : ℚ) / 1152921504606846976, (-815398915299901 : ℚ) / 1152921504606846976⟩, ⟨(-272015684599267 : ℚ) / 576460752303423488, (-498524075666433 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step40_accepted : step40.check = true := by
  apply step40.check_of_parts ABCFlow.Leg8Trace.Q2.step40_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2

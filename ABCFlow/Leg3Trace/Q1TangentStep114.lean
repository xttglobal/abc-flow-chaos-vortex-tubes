/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState115
import ABCFlow.Leg3Data.Q1TangentState114
import ABCFlow.Leg3Trace.Q1Step114

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step114 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step114
  inputBox := box114
  outputBox := box115
  tubeBox := ![![⟨(72150397689547 : ℚ) / 1152921504606846976, (22350991250109 : ℚ) / 288230376151711744⟩, ⟨(-74259288519121 : ℚ) / 576460752303423488, (-7136927475189 : ℚ) / 72057594037927936⟩, ⟨(-257098459760623 : ℚ) / 1152921504606846976, (-120722149143331 : ℚ) / 576460752303423488⟩], ![⟨(202313706673417 : ℚ) / 576460752303423488, (30381484498197 : ℚ) / 72057594037927936⟩, ⟨(-572295543694525 : ℚ) / 1152921504606846976, (-206354294406711 : ℚ) / 576460752303423488⟩, ⟨(-1087819207790775 : ℚ) / 1152921504606846976, (-1029820495200725 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step114_accepted : step114.check = true := by
  apply step114.check_of_parts ABCFlow.Leg3Trace.Q1.step114_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1

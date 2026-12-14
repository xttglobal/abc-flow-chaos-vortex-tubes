/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState101
import ABCFlow.Leg8Data.Q2TangentState100
import ABCFlow.Leg8Trace.Q2Step100

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step100 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step100
  inputBox := box100
  outputBox := box101
  tubeBox := ![![⟨(-122944098155611 : ℚ) / 576460752303423488, (-109616445034871 : ℚ) / 576460752303423488⟩, ⟨(-72016109878165 : ℚ) / 72057594037927936, (-1049295286896823 : ℚ) / 1152921504606846976⟩, ⟨(-305508585857295 : ℚ) / 288230376151711744, (-560461738699281 : ℚ) / 576460752303423488⟩], ![⟨(-748859730853513 : ℚ) / 1152921504606846976, (-321269973008171 : ℚ) / 576460752303423488⟩, ⟨(-3927219415906917 : ℚ) / 1152921504606846976, (-889810571616303 : ℚ) / 288230376151711744⟩, ⟨(-2022484077932627 : ℚ) / 576460752303423488, (-1843884909884781 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step100_accepted : step100.check = true := by
  apply step100.check_of_parts ABCFlow.Leg8Trace.Q2.step100_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2

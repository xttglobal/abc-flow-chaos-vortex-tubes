/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState95
import ABCFlow.Leg8Data.Q3TangentState94
import ABCFlow.Leg8Trace.Q3Step94

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step94 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step94
  inputBox := box94
  outputBox := box95
  tubeBox := ![![⟨(-118630476068547 : ℚ) / 576460752303423488, (-200845864273825 : ℚ) / 1152921504606846976⟩, ⟨(-310749881831121 : ℚ) / 288230376151711744, (-1143843043985193 : ℚ) / 1152921504606846976⟩, ⟨(-320218282237773 : ℚ) / 288230376151711744, (-1181192328484781 : ℚ) / 1152921504606846976⟩], ![⟨(-799995328506513 : ℚ) / 1152921504606846976, (-687968104611949 : ℚ) / 1152921504606846976⟩, ⟨(-266024972177233 : ℚ) / 72057594037927936, (-975731829840659 : ℚ) / 288230376151711744⟩, ⟨(-264840866902011 : ℚ) / 72057594037927936, (-3873252816709837 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step94_accepted : step94.check = true := by
  apply step94.check_of_parts ABCFlow.Leg8Trace.Q3.step94_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3

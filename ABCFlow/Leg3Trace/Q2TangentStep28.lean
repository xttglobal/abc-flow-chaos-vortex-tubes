/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState29
import ABCFlow.Leg3Data.Q2TangentState28
import ABCFlow.Leg3Trace.Q2Step28

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step28 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step28
  inputBox := box28
  outputBox := box29
  tubeBox := ![![⟨(1490791235515 : ℚ) / 288230376151711744, (850951024887 : ℚ) / 144115188075855872⟩, ⟨(-1785064293135 : ℚ) / 1152921504606846976, (-1388458574019 : ℚ) / 1152921504606846976⟩, ⟨(2517245545489 : ℚ) / 576460752303423488, (5592029926657 : ℚ) / 1152921504606846976⟩], ![⟨(-1086561838743 : ℚ) / 288230376151711744, (1867075551443 : ℚ) / 576460752303423488⟩, ⟨(-45727513609713 : ℚ) / 72057594037927936, (-177720694888375 : ℚ) / 288230376151711744⟩, ⟨(-337120732151691 : ℚ) / 576460752303423488, (-657645342590753 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step28_accepted : step28.check = true := by
  apply step28.check_of_parts ABCFlow.Leg3Trace.Q2.step28_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2

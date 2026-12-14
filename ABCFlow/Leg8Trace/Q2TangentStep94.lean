/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState95
import ABCFlow.Leg8Data.Q2TangentState94
import ABCFlow.Leg8Trace.Q2Step94

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step94 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step94
  inputBox := box94
  outputBox := box95
  tubeBox := ![![⟨(-237297301403953 : ℚ) / 1152921504606846976, (-50237951342283 : ℚ) / 288230376151711744⟩, ⟨(-1242441075085063 : ℚ) / 1152921504606846976, (-285874751439773 : ℚ) / 288230376151711744⟩, ⟨(-1280326854944935 : ℚ) / 1152921504606846976, (-590418085881973 : ℚ) / 576460752303423488⟩], ![⟨(-796708001890225 : ℚ) / 1152921504606846976, (-85676395617533 : ℚ) / 144115188075855872⟩, ⟨(-4237440255309697 : ℚ) / 1152921504606846976, (-242880245081481 : ℚ) / 72057594037927936⟩, ⟨(-4218228878261081 : ℚ) / 1152921504606846976, (-964020414553237 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step94_accepted : step94.check = true := by
  apply step94.check_of_parts ABCFlow.Leg8Trace.Q2.step94_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState29
import ABCFlow.Leg7Data.Q0TangentState28
import ABCFlow.Leg7Trace.Q0Step28

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step28 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step28
  inputBox := box28
  outputBox := box29
  tubeBox := ![![⟨(3385925348743 : ℚ) / 576460752303423488, (3857065002025 : ℚ) / 576460752303423488⟩, ⟨(-485893722883 : ℚ) / 288230376151711744, (-380226674975 : ℚ) / 288230376151711744⟩, ⟨(2859880333675 : ℚ) / 576460752303423488, (6344841039729 : ℚ) / 1152921504606846976⟩], ![⟨(-621966147191 : ℚ) / 144115188075855872, (710780814337 : ℚ) / 288230376151711744⟩, ⟨(-194186488210669 : ℚ) / 288230376151711744, (-375785846508775 : ℚ) / 576460752303423488⟩, ⟨(-361763328357491 : ℚ) / 576460752303423488, (-702484966111685 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step28_accepted : step28.check = true := by
  apply step28.check_of_parts ABCFlow.Leg7Trace.Q0.step28_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

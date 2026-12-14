/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState109
import ABCFlow.Leg8Data.Q0TangentState108
import ABCFlow.Leg8Trace.Q0Step108

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step108 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step108
  inputBox := box108
  outputBox := box109
  tubeBox := ![![⟨(-25581375045233 : ℚ) / 1152921504606846976, (-143768283523 : ℚ) / 288230376151711744⟩, ⟨(-455611906225579 : ℚ) / 1152921504606846976, (-388292666506683 : ℚ) / 1152921504606846976⟩, ⟨(-515492842557369 : ℚ) / 1152921504606846976, (-448503811331095 : ℚ) / 1152921504606846976⟩], ![⟨(28285501865423 : ℚ) / 1152921504606846976, (114525349300341 : ℚ) / 1152921504606846976⟩, ⟨(-776109042627565 : ℚ) / 576460752303423488, (-1312286893980415 : ℚ) / 1152921504606846976⟩, ⟨(-853675559762713 : ℚ) / 576460752303423488, (-1481245949848157 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step108_accepted : step108.check = true := by
  apply step108.check_of_parts ABCFlow.Leg8Trace.Q0.step108_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0

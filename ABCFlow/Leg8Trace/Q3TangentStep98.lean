/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState99
import ABCFlow.Leg8Data.Q3TangentState98
import ABCFlow.Leg8Trace.Q3Step98

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step98 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step98
  inputBox := box98
  outputBox := box99
  tubeBox := ![![⟨(-67876378312511 : ℚ) / 288230376151711744, (-130604567513423 : ℚ) / 576460752303423488⟩, ⟨(-1281728930896747 : ℚ) / 1152921504606846976, (-1221931412339733 : ℚ) / 1152921504606846976⟩, ⟨(-670274014791635 : ℚ) / 576460752303423488, (-643730092098141 : ℚ) / 576460752303423488⟩], ![⟨(-866103182903471 : ℚ) / 1152921504606846976, (-810198339690921 : ℚ) / 1152921504606846976⟩, ⟨(-4381481663087305 : ℚ) / 1152921504606846976, (-4154922328200899 : ℚ) / 1152921504606846976⟩, ⟨(-1113028039170381 : ℚ) / 288230376151711744, (-4252607006882365 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step98_accepted : step98.check = true := by
  apply step98.check_of_parts ABCFlow.Leg8Trace.Q3.step98_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3

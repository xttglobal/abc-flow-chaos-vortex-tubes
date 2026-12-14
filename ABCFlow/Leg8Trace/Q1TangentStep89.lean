/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState90
import ABCFlow.Leg8Data.Q1TangentState89
import ABCFlow.Leg8Trace.Q1Step89

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step89 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step89
  inputBox := box89
  outputBox := box90
  tubeBox := ![![⟨(-14972421392391 : ℚ) / 288230376151711744, (-25557759606393 : ℚ) / 1152921504606846976⟩, ⟨(-762388421742013 : ℚ) / 1152921504606846976, (-669912531614959 : ℚ) / 1152921504606846976⟩, ⟨(-807287484253553 : ℚ) / 1152921504606846976, (-359799624096915 : ℚ) / 576460752303423488⟩], ![⟨(-264016800255515 : ℚ) / 1152921504606846976, (-155635355350191 : ℚ) / 1152921504606846976⟩, ⟨(-1317310718577927 : ℚ) / 576460752303423488, (-2317158703991717 : ℚ) / 1152921504606846976⟩, ⟨(-2591974494958375 : ℚ) / 1152921504606846976, (-2277880078302119 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step89_accepted : step89.check = true := by
  apply step89.check_of_parts ABCFlow.Leg8Trace.Q1.step89_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1

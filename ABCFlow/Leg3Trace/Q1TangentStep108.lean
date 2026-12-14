/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState109
import ABCFlow.Leg3Data.Q1TangentState108
import ABCFlow.Leg3Trace.Q1Step108

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step108 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step108
  inputBox := box108
  outputBox := box109
  tubeBox := ![![⟨(-22184290187583 : ℚ) / 1152921504606846976, (-805071300105 : ℚ) / 576460752303423488⟩, ⟨(-189781378167039 : ℚ) / 576460752303423488, (-80962647285287 : ℚ) / 288230376151711744⟩, ⟨(-107271976978569 : ℚ) / 288230376151711744, (-373609178692201 : ℚ) / 1152921504606846976⟩], ![⟨(21786279245573 : ℚ) / 1152921504606846976, (53479442683717 : ℚ) / 576460752303423488⟩, ⟨(-1554971997653503 : ℚ) / 1152921504606846976, (-1316491026840449 : ℚ) / 1152921504606846976⟩, ⟨(-1710000421765909 : ℚ) / 1152921504606846976, (-371197372006637 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step108_accepted : step108.check = true := by
  apply step108.check_of_parts ABCFlow.Leg3Trace.Q1.step108_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1

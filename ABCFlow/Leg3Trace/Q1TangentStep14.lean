/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState15
import ABCFlow.Leg3Data.Q1TangentState14
import ABCFlow.Leg3Trace.Q1Step14

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step14 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step14
  inputBox := box14
  outputBox := box15
  tubeBox := ![![⟨(434924664607 : ℚ) / 576460752303423488, (1055288496167 : ℚ) / 1152921504606846976⟩, ⟨(-336468845601 : ℚ) / 576460752303423488, (-275514257059 : ℚ) / 576460752303423488⟩, ⟨(176786595435 : ℚ) / 144115188075855872, (1513002990937 : ℚ) / 1152921504606846976⟩], ![⟨(-166123903299023 : ℚ) / 1152921504606846976, (-144522599132687 : ℚ) / 1152921504606846976⟩, ⟨(-188722483438013 : ℚ) / 576460752303423488, (-350821378345483 : ℚ) / 1152921504606846976⟩, ⟨(-343581070301093 : ℚ) / 1152921504606846976, (-315672732978881 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step14_accepted : step14.check = true := by
  apply step14.check_of_parts ABCFlow.Leg3Trace.Q1.step14_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1

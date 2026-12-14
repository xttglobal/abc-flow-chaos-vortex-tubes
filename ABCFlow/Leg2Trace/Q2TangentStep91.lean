/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState92
import ABCFlow.Leg2Data.Q2TangentState91
import ABCFlow.Leg2Trace.Q2Step91

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step91 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step91
  inputBox := box91
  outputBox := box92
  tubeBox := ![![⟨(-118216537292011 : ℚ) / 1152921504606846976, (-42274909937457 : ℚ) / 576460752303423488⟩, ⟨(-843115067361501 : ℚ) / 1152921504606846976, (-375788849243885 : ℚ) / 576460752303423488⟩, ⟨(-109392672024589 : ℚ) / 144115188075855872, (-786815985223683 : ℚ) / 1152921504606846976⟩], ![⟨(-493638778681123 : ℚ) / 1152921504606846976, (-93692582932185 : ℚ) / 288230376151711744⟩, ⟨(-3299613877524035 : ℚ) / 1152921504606846976, (-1468435049897915 : ℚ) / 576460752303423488⟩, ⟨(-1626499398098629 : ℚ) / 576460752303423488, (-723061068692383 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step91_accepted : step91.check = true := by
  apply step91.check_of_parts ABCFlow.Leg2Trace.Q2.step91_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2

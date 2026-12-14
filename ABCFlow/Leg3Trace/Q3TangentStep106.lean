/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState107
import ABCFlow.Leg3Data.Q3TangentState106
import ABCFlow.Leg3Trace.Q3Step106

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step106 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step106
  inputBox := box106
  outputBox := box107
  tubeBox := ![![⟨(-63760933079119 : ℚ) / 1152921504606846976, (-39407679181061 : ℚ) / 1152921504606846976⟩, ⟨(-247557426990281 : ℚ) / 576460752303423488, (-425107476547739 : ℚ) / 1152921504606846976⟩, ⟨(-545248018023177 : ℚ) / 1152921504606846976, (-236341005538983 : ℚ) / 576460752303423488⟩], ![⟨(-18553141822835 : ℚ) / 144115188075855872, (-44981062073003 : ℚ) / 1152921504606846976⟩, ⟨(-2044608687391835 : ℚ) / 1152921504606846976, (-1746265002891327 : ℚ) / 1152921504606846976⟩, ⟨(-34043817034391 : ℚ) / 18014398509481984, (-469873746459173 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step106_accepted : step106.check = true := by
  apply step106.check_of_parts ABCFlow.Leg3Trace.Q3.step106_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3

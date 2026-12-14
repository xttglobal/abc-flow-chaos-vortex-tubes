/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState107
import ABCFlow.Leg3Data.Q2TangentState106
import ABCFlow.Leg3Trace.Q2Step106

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step106 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step106
  inputBox := box106
  outputBox := box107
  tubeBox := ![![⟨(-63505531689149 : ℚ) / 1152921504606846976, (-39194269792103 : ℚ) / 1152921504606846976⟩, ⟨(-247037539830167 : ℚ) / 576460752303423488, (-212105204713903 : ℚ) / 576460752303423488⟩, ⟨(-544155566542447 : ℚ) / 1152921504606846976, (-471744396800447 : ℚ) / 1152921504606846976⟩], ![⟨(-146426933554787 : ℚ) / 1152921504606846976, (-43584192095889 : ℚ) / 1152921504606846976⟩, ⟨(-2032131780189059 : ℚ) / 1152921504606846976, (-108472397874547 : ℚ) / 72057594037927936⟩, ⟨(-1082743413450893 : ℚ) / 576460752303423488, (-1868047130447867 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step106_accepted : step106.check = true := by
  apply step106.check_of_parts ABCFlow.Leg3Trace.Q2.step106_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2

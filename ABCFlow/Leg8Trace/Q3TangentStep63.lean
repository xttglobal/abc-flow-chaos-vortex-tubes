/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState64
import ABCFlow.Leg8Data.Q3TangentState63
import ABCFlow.Leg8Trace.Q3Step63

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step63 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step63
  inputBox := box63
  outputBox := box64
  tubeBox := ![![⟨(706182418035335 : ℚ) / 1152921504606846976, (738200304677903 : ℚ) / 1152921504606846976⟩, ⟨(-346537123839387 : ℚ) / 576460752303423488, (-669145981299783 : ℚ) / 1152921504606846976⟩, ⟨(65348938079591 : ℚ) / 144115188075855872, (278856022347491 : ℚ) / 576460752303423488⟩], ![⟨(56449611661449 : ℚ) / 18014398509481984, (475864245276395 : ℚ) / 144115188075855872⟩, ⟨(-3990822637114089 : ℚ) / 1152921504606846976, (-3829908772871659 : ℚ) / 1152921504606846976⟩, ⟨(1491444734002903 : ℚ) / 576460752303423488, (3137366203861201 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step63_accepted : step63.check = true := by
  apply step63.check_of_parts ABCFlow.Leg8Trace.Q3.step63_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3

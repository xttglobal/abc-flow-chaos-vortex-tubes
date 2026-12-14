/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState82
import ABCFlow.Leg8Data.Q2TangentState81
import ABCFlow.Leg8Trace.Q2Step81

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step81 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step81
  inputBox := box81
  outputBox := box82
  tubeBox := ![![⟨(60713815425271 : ℚ) / 576460752303423488, (135143466535813 : ℚ) / 1152921504606846976⟩, ⟨(-144802802157087 : ℚ) / 576460752303423488, (-132572527927139 : ℚ) / 576460752303423488⟩, ⟨(-319766766442409 : ℚ) / 1152921504606846976, (-280641631454669 : ℚ) / 1152921504606846976⟩], ![⟨(44404569282431 : ℚ) / 144115188075855872, (420865449399179 : ℚ) / 1152921504606846976⟩, ⟨(-141820246523869 : ℚ) / 144115188075855872, (-1065755474850227 : ℚ) / 1152921504606846976⟩, ⟨(-223289530719607 : ℚ) / 288230376151711744, (-741220095733633 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step81_accepted : step81.check = true := by
  apply step81.check_of_parts ABCFlow.Leg8Trace.Q2.step81_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2

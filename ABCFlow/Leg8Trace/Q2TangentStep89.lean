/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState90
import ABCFlow.Leg8Data.Q2TangentState89
import ABCFlow.Leg8Trace.Q2Step89

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step89 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step89
  inputBox := box89
  outputBox := box90
  tubeBox := ![![⟨(-29816219879501 : ℚ) / 576460752303423488, (-12647885422103 : ℚ) / 576460752303423488⟩, ⟨(-95281344576615 : ℚ) / 144115188075855872, (-669764046223507 : ℚ) / 1152921504606846976⟩, ⟨(-807225253007611 : ℚ) / 1152921504606846976, (-719527434923685 : ℚ) / 1152921504606846976⟩], ![⟨(-132061901206893 : ℚ) / 576460752303423488, (-155235981243953 : ℚ) / 1152921504606846976⟩, ⟨(-1322345284359119 : ℚ) / 576460752303423488, (-2325924436614939 : ℚ) / 1152921504606846976⟩, ⟨(-2602637103103189 : ℚ) / 1152921504606846976, (-1143642007912885 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step89_accepted : step89.check = true := by
  apply step89.check_of_parts ABCFlow.Leg8Trace.Q2.step89_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2

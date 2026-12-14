/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState90
import ABCFlow.Leg4Data.Q3TangentState89
import ABCFlow.Leg4Trace.Q3Step89

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step89 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step89
  inputBox := box89
  outputBox := box90
  tubeBox := ![![⟨(-2755751084417 : ℚ) / 1152921504606846976, (5559453996323 : ℚ) / 288230376151711744⟩, ⟨(-286425311014447 : ℚ) / 576460752303423488, (-250828759652061 : ℚ) / 576460752303423488⟩, ⟨(-620462063624529 : ℚ) / 1152921504606846976, (-552133031546945 : ℚ) / 1152921504606846976⟩], ![⟨(-73010626758837 : ℚ) / 1152921504606846976, (1550042143361 : ℚ) / 144115188075855872⟩, ⟨(-1029974432851135 : ℚ) / 576460752303423488, (-1807491723647999 : ℚ) / 1152921504606846976⟩, ⟨(-254816481731945 : ℚ) / 144115188075855872, (-222764773216709 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step89_accepted : step89.check = true := by
  apply step89.check_of_parts ABCFlow.Leg4Trace.Q3.step89_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3

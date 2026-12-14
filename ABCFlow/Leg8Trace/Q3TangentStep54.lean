/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState55
import ABCFlow.Leg8Data.Q3TangentState54
import ABCFlow.Leg8Trace.Q3Step54

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step54 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step54
  inputBox := box54
  outputBox := box55
  tubeBox := ![![⟨(44398109670851 : ℚ) / 144115188075855872, (410539306359367 : ℚ) / 1152921504606846976⟩, ⟨(-341588110834949 : ℚ) / 1152921504606846976, (-145002144757317 : ℚ) / 576460752303423488⟩, ⟨(16705014753689 : ℚ) / 72057594037927936, (311323604246411 : ℚ) / 1152921504606846976⟩], ![⟨(910802072966427 : ℚ) / 576460752303423488, (258417667895 : ℚ) / 140737488355328⟩, ⟨(-138515396570047 : ℚ) / 72057594037927936, (-974930832662351 : ℚ) / 576460752303423488⟩, ⟨(1176198314790325 : ℚ) / 1152921504606846976, (1455253644280281 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step54_accepted : step54.check = true := by
  apply step54.check_of_parts ABCFlow.Leg8Trace.Q3.step54_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3

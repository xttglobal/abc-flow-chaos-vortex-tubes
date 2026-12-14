/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState30
import ABCFlow.Leg8Data.Q0TangentState29
import ABCFlow.Leg8Trace.Q0Step29

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step29 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step29
  inputBox := box29
  outputBox := box30
  tubeBox := ![![⟨(65084909127 : ℚ) / 9007199254740992, (1190880530241 : ℚ) / 144115188075855872⟩, ⟨(-2773800363337 : ℚ) / 1152921504606846976, (-1087575020193 : ℚ) / 576460752303423488⟩, ⟨(3422475653289 : ℚ) / 576460752303423488, (7621660154889 : ℚ) / 1152921504606846976⟩], ![⟨(4026104775845 : ℚ) / 1152921504606846976, (12599488123285 : ℚ) / 1152921504606846976⟩, ⟨(-376087475796995 : ℚ) / 576460752303423488, (-732998597169319 : ℚ) / 1152921504606846976⟩, ⟨(-688485306294481 : ℚ) / 1152921504606846976, (-674430259131699 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step29_accepted : step29.check = true := by
  apply step29.check_of_parts ABCFlow.Leg8Trace.Q0.step29_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0

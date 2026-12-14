/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState83
import ABCFlow.Leg2Data.Q2TangentState82
import ABCFlow.Leg2Trace.Q2Step82

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step82 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step82
  inputBox := box82
  outputBox := box83
  tubeBox := ![![⟨(92078266783173 : ℚ) / 1152921504606846976, (52449920298029 : ℚ) / 576460752303423488⟩, ⟨(-139944633741875 : ℚ) / 576460752303423488, (-63169453341607 : ℚ) / 288230376151711744⟩, ⟨(-79115373823017 : ℚ) / 288230376151711744, (-279894712141951 : ℚ) / 1152921504606846976⟩], ![⟨(290163384086283 : ℚ) / 1152921504606846976, (352768121747067 : ℚ) / 1152921504606846976⟩, ⟨(-1213869667061221 : ℚ) / 1152921504606846976, (-8745479128537 : ℚ) / 9007199254740992⟩, ⟨(-1046175653395093 : ℚ) / 1152921504606846976, (-887464518494831 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step82_accepted : step82.check = true := by
  apply step82.check_of_parts ABCFlow.Leg2Trace.Q2.step82_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2

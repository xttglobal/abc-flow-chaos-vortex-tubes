/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState4
import ABCFlow.Leg2Data.Q1TangentState3
import ABCFlow.Leg2Trace.Q1Step3

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step3 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step3
  inputBox := box3
  outputBox := box4
  tubeBox := ![![⟨(-694507955499 : ℚ) / 1152921504606846976, (-645501722319 : ℚ) / 1152921504606846976⟩, ⟨(-945577226431 : ℚ) / 576460752303423488, (-14258740947 : ℚ) / 9007199254740992⟩, ⟨(607331979903 : ℚ) / 1152921504606846976, (804017398967 : ℚ) / 1152921504606846976⟩], ![⟨(-377663434830559 : ℚ) / 1152921504606846976, (-373555839866119 : ℚ) / 1152921504606846976⟩, ⟨(-10607611525949 : ℚ) / 1152921504606846976, (19022794792687 : ℚ) / 576460752303423488⟩, ⟨(-55209775548035 : ℚ) / 1152921504606846976, (-39151323127781 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step3_accepted : step3.check = true := by
  apply step3.check_of_parts ABCFlow.Leg2Trace.Q1.step3_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1

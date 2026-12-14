/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState7
import ABCFlow.Leg2Data.Q1TangentState6
import ABCFlow.Leg2Trace.Q1Step6

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step6 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step6
  inputBox := box6
  outputBox := box7
  tubeBox := ![![⟨(-117667705693 : ℚ) / 288230376151711744, (-338895368057 : ℚ) / 1152921504606846976⟩, ⟨(-908946214785 : ℚ) / 576460752303423488, (-1725609355185 : ℚ) / 1152921504606846976⟩, ⟨(514680021899 : ℚ) / 576460752303423488, (1140536579309 : ℚ) / 1152921504606846976⟩], ![⟨(-87912864248993 : ℚ) / 288230376151711744, (-333131324858373 : ℚ) / 1152921504606846976⟩, ⟨(-70987909042055 : ℚ) / 576460752303423488, (-49104475785715 : ℚ) / 576460752303423488⟩, ⟨(-29969432330075 : ℚ) / 288230376151711744, (-95335072047125 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step6_accepted : step6.check = true := by
  apply step6.check_of_parts ABCFlow.Leg2Trace.Q1.step6_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1

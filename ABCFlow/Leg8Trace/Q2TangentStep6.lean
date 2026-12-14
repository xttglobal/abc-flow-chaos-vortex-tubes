/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState7
import ABCFlow.Leg8Data.Q2TangentState6
import ABCFlow.Leg8Trace.Q2Step6

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step6 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step6
  inputBox := box6
  outputBox := box7
  tubeBox := ![![⟨(-539508178849 : ℚ) / 1152921504606846976, (-194341495063 : ℚ) / 576460752303423488⟩, ⟨(-1039388127063 : ℚ) / 576460752303423488, (-1973533553195 : ℚ) / 1152921504606846976⟩, ⟨(587585748707 : ℚ) / 576460752303423488, (650985986985 : ℚ) / 576460752303423488⟩], ![⟨(-351358106478071 : ℚ) / 1152921504606846976, (-166413110866121 : ℚ) / 576460752303423488⟩, ⟨(-141556298181321 : ℚ) / 1152921504606846976, (-24452160539197 : ℚ) / 288230376151711744⟩, ⟨(-30173973864735 : ℚ) / 288230376151711744, (-24022225235357 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step6_accepted : step6.check = true := by
  apply step6.check_of_parts ABCFlow.Leg8Trace.Q2.step6_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2

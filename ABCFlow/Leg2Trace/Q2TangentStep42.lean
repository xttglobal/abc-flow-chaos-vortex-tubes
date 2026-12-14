/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState43
import ABCFlow.Leg2Data.Q2TangentState42
import ABCFlow.Leg2Trace.Q2Step42

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step42 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step42
  inputBox := box42
  outputBox := box43
  tubeBox := ![![⟨(47985391496867 : ℚ) / 1152921504606846976, (28035184871587 : ℚ) / 576460752303423488⟩, ⟨(-35187886825571 : ℚ) / 1152921504606846976, (-7284653967785 : ℚ) / 288230376151711744⟩, ⟨(32842825992567 : ℚ) / 1152921504606846976, (19253698945299 : ℚ) / 576460752303423488⟩], ![⟨(254811784247281 : ℚ) / 1152921504606846976, (302995930823181 : ℚ) / 1152921504606846976⟩, ⟨(-838780802933097 : ℚ) / 1152921504606846976, (-823440198526987 : ℚ) / 1152921504606846976⟩, ⟨(-854498869537 : ℚ) / 2251799813685248, (-94313508371343 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step42_accepted : step42.check = true := by
  apply step42.check_of_parts ABCFlow.Leg2Trace.Q2.step42_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2

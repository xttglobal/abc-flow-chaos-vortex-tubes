/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState43
import ABCFlow.Leg7Data.Q2TangentState42
import ABCFlow.Leg7Trace.Q2Step42

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step42 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step42
  inputBox := box42
  outputBox := box43
  tubeBox := ![![⟨(49350495139021 : ℚ) / 1152921504606846976, (3599684410441 : ℚ) / 72057594037927936⟩, ⟨(-35118361596353 : ℚ) / 1152921504606846976, (-29083882424269 : ℚ) / 1152921504606846976⟩, ⟨(33440538880819 : ℚ) / 1152921504606846976, (39115126939209 : ℚ) / 1152921504606846976⟩], ![⟨(58997384300575 : ℚ) / 288230376151711744, (17540946661023 : ℚ) / 72057594037927936⟩, ⟨(-906372171738839 : ℚ) / 1152921504606846976, (-894734403384043 : ℚ) / 1152921504606846976⟩, ⟨(-544014280085887 : ℚ) / 1152921504606846976, (-121697630221525 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step42_accepted : step42.check = true := by
  apply step42.check_of_parts ABCFlow.Leg7Trace.Q2.step42_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

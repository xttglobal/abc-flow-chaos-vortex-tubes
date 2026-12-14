/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState40
import ABCFlow.Leg7Data.Q3TangentState39
import ABCFlow.Leg7Trace.Q3Step39

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step39 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step39
  inputBox := box39
  outputBox := box40
  tubeBox := ![![⟨(31333485071123 : ℚ) / 1152921504606846976, (36419000137103 : ℚ) / 1152921504606846976⟩, ⟨(-2429039339 : ℚ) / 140737488355328, (-16398975852667 : ℚ) / 1152921504606846976⟩, ⟨(21398211172685 : ℚ) / 1152921504606846976, (12371876541747 : ℚ) / 576460752303423488⟩], ![⟨(140299906010327 : ℚ) / 1152921504606846976, (84054196212975 : ℚ) / 576460752303423488⟩, ⟨(-442934787980365 : ℚ) / 576460752303423488, (-220409210048505 : ℚ) / 288230376151711744⟩, ⟨(-670858513407875 : ℚ) / 1152921504606846976, (-634936145095985 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step39_accepted : step39.check = true := by
  apply step39.check_of_parts ABCFlow.Leg7Trace.Q3.step39_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3

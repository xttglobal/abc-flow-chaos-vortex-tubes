/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState40
import ABCFlow.Leg4Data.Q0TangentState39
import ABCFlow.Leg4Trace.Q0Step39

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step39 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step39
  inputBox := box39
  outputBox := box40
  tubeBox := ![![⟨(26639007879475 : ℚ) / 1152921504606846976, (31015364510687 : ℚ) / 1152921504606846976⟩, ⟨(-17495806207065 : ℚ) / 1152921504606846976, (-3605010820619 : ℚ) / 288230376151711744⟩, ⟨(9167578125657 : ℚ) / 576460752303423488, (10639805945351 : ℚ) / 576460752303423488⟩], ![⟨(59091762760611 : ℚ) / 576460752303423488, (71206816286791 : ℚ) / 576460752303423488⟩, ⟨(-391760659507617 : ℚ) / 576460752303423488, (-390563035494803 : ℚ) / 576460752303423488⟩, ⟨(-297690354019417 : ℚ) / 576460752303423488, (-560215100432585 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step39_accepted : step39.check = true := by
  apply step39.check_of_parts ABCFlow.Leg4Trace.Q0.step39_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0

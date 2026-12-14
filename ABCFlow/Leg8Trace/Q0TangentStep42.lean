/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState43
import ABCFlow.Leg8Data.Q0TangentState42
import ABCFlow.Leg8Trace.Q0Step42

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step42 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step42
  inputBox := box42
  outputBox := box43
  tubeBox := ![![⟨(54580306880459 : ℚ) / 1152921504606846976, (63770492224509 : ℚ) / 1152921504606846976⟩, ⟨(-39929505780563 : ℚ) / 1152921504606846976, (-4133150991365 : ℚ) / 144115188075855872⟩, ⟨(18661615324003 : ℚ) / 576460752303423488, (10938172698365 : ℚ) / 288230376151711744⟩], ![⟨(126209590726305 : ℚ) / 576460752303423488, (300193871080327 : ℚ) / 1152921504606846976⟩, ⟨(-105414500442693 : ℚ) / 144115188075855872, (-828384771209161 : ℚ) / 1152921504606846976⟩, ⟨(-446402680226179 : ℚ) / 1152921504606846976, (-386462650533187 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step42_accepted : step42.check = true := by
  apply step42.check_of_parts ABCFlow.Leg8Trace.Q0.step42_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0

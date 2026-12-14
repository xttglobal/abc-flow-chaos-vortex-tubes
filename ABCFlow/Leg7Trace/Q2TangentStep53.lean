/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState54
import ABCFlow.Leg7Data.Q2TangentState53
import ABCFlow.Leg7Trace.Q2Step53

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step53 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step53
  inputBox := box53
  outputBox := box54
  tubeBox := ![![⟨(277276505160677 : ℚ) / 1152921504606846976, (40428089490073 : ℚ) / 144115188075855872⟩, ⟨(-259104497507473 : ℚ) / 1152921504606846976, (-108837399389291 : ℚ) / 576460752303423488⟩, ⟨(204808713851119 : ℚ) / 1152921504606846976, (241133109587773 : ℚ) / 1152921504606846976⟩], ![⟨(1460939084647111 : ℚ) / 1152921504606846976, (857652502233415 : ℚ) / 576460752303423488⟩, ⟨(-235936265040333 : ℚ) / 144115188075855872, (-836419269594669 : ℚ) / 576460752303423488⟩, ⟨(773164458083887 : ℚ) / 1152921504606846976, (508766738248769 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step53_accepted : step53.check = true := by
  apply step53.check_of_parts ABCFlow.Leg7Trace.Q2.step53_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

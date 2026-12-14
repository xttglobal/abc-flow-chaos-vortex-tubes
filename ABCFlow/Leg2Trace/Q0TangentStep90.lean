/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState91
import ABCFlow.Leg2Data.Q0TangentState90
import ABCFlow.Leg2Trace.Q0Step90

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step90 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step90
  inputBox := box90
  outputBox := box91
  tubeBox := ![![⟨(-43034605485927 : ℚ) / 576460752303423488, (-53791913098749 : ℚ) / 1152921504606846976⟩, ⟨(-5891461738221 : ℚ) / 9007199254740992, (-666635699646889 : ℚ) / 1152921504606846976⟩, ⟨(-98619072158859 : ℚ) / 144115188075855872, (-352763607088425 : ℚ) / 576460752303423488⟩], ![⟨(-189514145032843 : ℚ) / 576460752303423488, (-265032686696553 : ℚ) / 1152921504606846976⟩, ⟨(-2939987064918767 : ℚ) / 1152921504606846976, (-1298903038332671 : ℚ) / 576460752303423488⟩, ⟨(-2893743546994119 : ℚ) / 1152921504606846976, (-1277869815260555 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step90_accepted : step90.check = true := by
  apply step90.check_of_parts ABCFlow.Leg2Trace.Q0.step90_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0

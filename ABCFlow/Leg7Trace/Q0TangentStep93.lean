/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState94
import ABCFlow.Leg7Data.Q0TangentState93
import ABCFlow.Leg7Trace.Q0Step93

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step93 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step93
  inputBox := box93
  outputBox := box94
  tubeBox := ![![⟨(-180709742260973 : ℚ) / 1152921504606846976, (-69776890436923 : ℚ) / 576460752303423488⟩, ⟨(-564500320374855 : ℚ) / 576460752303423488, (-508121670135829 : ℚ) / 576460752303423488⟩, ⟨(-145645593484049 : ℚ) / 144115188075855872, (-1055581867554761 : ℚ) / 1152921504606846976⟩], ![⟨(-665975559481681 : ℚ) / 1152921504606846976, (-4157333234081 : ℚ) / 9007199254740992⟩, ⟨(-1003486047052271 : ℚ) / 288230376151711744, (-3601244423388453 : ℚ) / 1152921504606846976⟩, ⟨(-3957971657410113 : ℚ) / 1152921504606846976, (-886323212062761 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step93_accepted : step93.check = true := by
  apply step93.check_of_parts ABCFlow.Leg7Trace.Q0.step93_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

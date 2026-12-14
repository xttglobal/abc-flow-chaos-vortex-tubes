/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState109
import ABCFlow.Leg8Data.Q3TangentState108
import ABCFlow.Leg8Trace.Q3Step108

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step108 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step108
  inputBox := box108
  outputBox := box109
  tubeBox := ![![⟨(-3283748421773 : ℚ) / 144115188075855872, (-8747083653 : ℚ) / 9007199254740992⟩, ⟨(-229294222217233 : ℚ) / 576460752303423488, (-48853981015273 : ℚ) / 144115188075855872⟩, ⟨(-16204693198487 : ℚ) / 36028797018963968, (-112765018990939 : ℚ) / 288230376151711744⟩], ![⟨(12606690096321 : ℚ) / 576460752303423488, (56511835485879 : ℚ) / 576460752303423488⟩, ⟨(-395318522487783 : ℚ) / 288230376151711744, (-1337015552829609 : ℚ) / 1152921504606846976⟩, ⟨(-1738465804352567 : ℚ) / 1152921504606846976, (-94237830040463 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step108_accepted : step108.check = true := by
  apply step108.check_of_parts ABCFlow.Leg8Trace.Q3.step108_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3

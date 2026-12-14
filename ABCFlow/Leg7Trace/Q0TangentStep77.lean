/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState78
import ABCFlow.Leg7Data.Q0TangentState77
import ABCFlow.Leg7Trace.Q0Step77

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step77 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step77
  inputBox := box77
  outputBox := box78
  tubeBox := ![![⟨(98140517099307 : ℚ) / 576460752303423488, (218066645249175 : ℚ) / 1152921504606846976⟩, ⟨(-123703307411607 : ℚ) / 576460752303423488, (-236771907697121 : ℚ) / 1152921504606846976⟩, ⟨(-37027219209009 : ℚ) / 288230376151711744, (-53752160569389 : ℚ) / 576460752303423488⟩], ![⟨(370354823054395 : ℚ) / 576460752303423488, (871146206205163 : ℚ) / 1152921504606846976⟩, ⟨(-310324043899153 : ℚ) / 288230376151711744, (-285198347542575 : ℚ) / 288230376151711744⟩, ⟨(-203366324710715 : ℚ) / 1152921504606846976, (-1041147753427 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step77_accepted : step77.check = true := by
  apply step77.check_of_parts ABCFlow.Leg7Trace.Q0.step77_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

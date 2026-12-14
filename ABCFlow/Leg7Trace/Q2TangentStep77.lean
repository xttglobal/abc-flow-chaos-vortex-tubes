/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState78
import ABCFlow.Leg7Data.Q2TangentState77
import ABCFlow.Leg7Trace.Q2Step77

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step77 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step77
  inputBox := box77
  outputBox := box78
  tubeBox := ![![⟨(196983825480235 : ℚ) / 1152921504606846976, (27360986684413 : ℚ) / 144115188075855872⟩, ⟨(-124026968885521 : ℚ) / 576460752303423488, (-237271559543775 : ℚ) / 1152921504606846976⟩, ⟨(-9228942533583 : ℚ) / 72057594037927936, (-106928294029789 : ℚ) / 1152921504606846976⟩], ![⟨(750288324690997 : ℚ) / 1152921504606846976, (220531499515127 : ℚ) / 288230376151711744⟩, ⟨(-1253220103665159 : ℚ) / 1152921504606846976, (-1151547889645861 : ℚ) / 1152921504606846976⟩, ⟨(-802352436349 : ℚ) / 4503599627370496, (-1047425007505 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step77_accepted : step77.check = true := by
  apply step77.check_of_parts ABCFlow.Leg7Trace.Q2.step77_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

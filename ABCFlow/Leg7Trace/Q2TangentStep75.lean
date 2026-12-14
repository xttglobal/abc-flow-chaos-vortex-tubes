/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState76
import ABCFlow.Leg7Data.Q2TangentState75
import ABCFlow.Leg7Trace.Q2Step75

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step75 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step75
  inputBox := box75
  outputBox := box76
  tubeBox := ![![⟨(58724727984801 : ℚ) / 288230376151711744, (265173758899585 : ℚ) / 1152921504606846976⟩, ⟨(-274228061852971 : ℚ) / 1152921504606846976, (-250707892551605 : ℚ) / 1152921504606846976⟩, ⟨(-8787388951269 : ℚ) / 144115188075855872, (-5929325657881 : ℚ) / 288230376151711744⟩], ![⟨(243134037334309 : ℚ) / 288230376151711744, (18034327226857 : ℚ) / 18014398509481984⟩, ⟨(-735900153430541 : ℚ) / 576460752303423488, (-1303244803331109 : ℚ) / 1152921504606846976⟩, ⟨(146731490881061 : ℚ) / 1152921504606846976, (372886598313701 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step75_accepted : step75.check = true := by
  apply step75.check_of_parts ABCFlow.Leg7Trace.Q2.step75_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

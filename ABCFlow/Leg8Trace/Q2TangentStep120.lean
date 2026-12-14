/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState121
import ABCFlow.Leg8Data.Q2TangentState120
import ABCFlow.Leg8Trace.Q2Step120

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step120 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step120
  inputBox := box120
  outputBox := box121
  tubeBox := ![![⟨(118545382964173 : ℚ) / 576460752303423488, (17686047006575 : ℚ) / 72057594037927936⟩, ⟨(61650388618719 : ℚ) / 1152921504606846976, (29256374325659 : ℚ) / 288230376151711744⟩, ⟨(-384799167484701 : ℚ) / 1152921504606846976, (-344850172245613 : ℚ) / 1152921504606846976⟩], ![⟨(246635966356039 : ℚ) / 288230376151711744, (148360284855465 : ℚ) / 144115188075855872⟩, ⟨(90631114176533 : ℚ) / 288230376151711744, (148973880008031 : ℚ) / 288230376151711744⟩, ⟨(-771848716985203 : ℚ) / 576460752303423488, (-336663650795313 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step120_accepted : step120.check = true := by
  apply step120.check_of_parts ABCFlow.Leg8Trace.Q2.step120_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2

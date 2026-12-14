/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState18
import ABCFlow.Leg7Data.Q0TangentState17
import ABCFlow.Leg7Trace.Q0Step17

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step17 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step17
  inputBox := box17
  outputBox := box18
  tubeBox := ![![⟨(209877130703 : ℚ) / 144115188075855872, (1929940959105 : ℚ) / 1152921504606846976⟩, ⟨(-254787435123 : ℚ) / 576460752303423488, (-211395489909 : ℚ) / 576460752303423488⟩, ⟨(2018257958801 : ℚ) / 1152921504606846976, (2197503902391 : ℚ) / 1152921504606846976⟩], ![⟨(-55853448359889 : ℚ) / 576460752303423488, (-23964307658999 : ℚ) / 288230376151711744⟩, ⟨(-465832984565911 : ℚ) / 1152921504606846976, (-109116525811687 : ℚ) / 288230376151711744⟩, ⟨(-3434383246045 : ℚ) / 9007199254740992, (-205447903180413 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step17_accepted : step17.check = true := by
  apply step17.check_of_parts ABCFlow.Leg7Trace.Q0.step17_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState51
import ABCFlow.Leg7Data.Q0TangentState50
import ABCFlow.Leg7Trace.Q0Step50

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step50 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step50
  inputBox := box50
  outputBox := box51
  tubeBox := ![![⟨(173279670576919 : ℚ) / 1152921504606846976, (50780309136205 : ℚ) / 288230376151711744⟩, ⟨(-152927057821627 : ℚ) / 1152921504606846976, (-127561867825023 : ℚ) / 1152921504606846976⟩, ⟨(970853400101 : ℚ) / 9007199254740992, (73586205951071 : ℚ) / 576460752303423488⟩], ![⟨(111729691621701 : ℚ) / 144115188075855872, (528181330600413 : ℚ) / 576460752303423488⟩, ⟨(-676381383211497 : ℚ) / 576460752303423488, (-1233932820569981 : ℚ) / 1152921504606846976⟩, ⟨(104634867617013 : ℚ) / 576460752303423488, (373785801510141 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step50_accepted : step50.check = true := by
  apply step50.check_of_parts ABCFlow.Leg7Trace.Q0.step50_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

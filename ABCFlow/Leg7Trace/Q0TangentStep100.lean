/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState101
import ABCFlow.Leg7Data.Q0TangentState100
import ABCFlow.Leg7Trace.Q0Step100

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step100 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step100
  inputBox := box100
  outputBox := box101
  tubeBox := ![![⟨(-276697131461609 : ℚ) / 1152921504606846976, (-31932808754779 : ℚ) / 144115188075855872⟩, ⟨(-162291815978861 : ℚ) / 144115188075855872, (-1205662199804299 : ℚ) / 1152921504606846976⟩, ⟨(-1366638416561839 : ℚ) / 1152921504606846976, (-159822593477865 : ℚ) / 144115188075855872⟩], ![⟨(-446731020031851 : ℚ) / 576460752303423488, (-796913023320419 : ℚ) / 1152921504606846976⟩, ⟨(-573803488485711 : ℚ) / 144115188075855872, (-1059467098791951 : ℚ) / 288230376151711744⟩, ⟨(-4690299428456759 : ℚ) / 1152921504606846976, (-1089549519241023 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step100_accepted : step100.check = true := by
  apply step100.check_of_parts ABCFlow.Leg7Trace.Q0.step100_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

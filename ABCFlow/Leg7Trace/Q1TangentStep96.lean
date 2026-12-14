/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState97
import ABCFlow.Leg7Data.Q1TangentState96
import ABCFlow.Leg7Trace.Q1Step96

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step96 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step96
  inputBox := box96
  outputBox := box97
  tubeBox := ![![⟨(-275037767894203 : ℚ) / 1152921504606846976, (-242234707636771 : ℚ) / 1152921504606846976⟩, ⟨(-85769705208861 : ℚ) / 72057594037927936, (-642602190390677 : ℚ) / 576460752303423488⟩, ⟨(-708928048887763 : ℚ) / 576460752303423488, (-663609800777769 : ℚ) / 576460752303423488⟩], ![⟨(-236338131884463 : ℚ) / 288230376151711744, (-842016682267407 : ℚ) / 1152921504606846976⟩, ⟨(-609312619614429 : ℚ) / 144115188075855872, (-4542621734357887 : ℚ) / 1152921504606846976⟩, ⟨(-2438495950645165 : ℚ) / 576460752303423488, (-4523620020788761 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step96_accepted : step96.check = true := by
  apply step96.check_of_parts ABCFlow.Leg7Trace.Q1.step96_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1

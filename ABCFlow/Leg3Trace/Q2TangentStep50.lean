/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState51
import ABCFlow.Leg3Data.Q2TangentState50
import ABCFlow.Leg3Trace.Q2Step50

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step50 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step50
  inputBox := box50
  outputBox := box51
  tubeBox := ![![⟨(19693225841077 : ℚ) / 144115188075855872, (184517451729449 : ℚ) / 1152921504606846976⟩, ⟨(-141993017002003 : ℚ) / 1152921504606846976, (-29655326955757 : ℚ) / 288230376151711744⟩, ⟨(114575031327479 : ℚ) / 1152921504606846976, (33879637172609 : ℚ) / 288230376151711744⟩], ![⟨(952316031695999 : ℚ) / 1152921504606846976, (140455160833371 : ℚ) / 144115188075855872⟩, ⟨(-1355337430794737 : ℚ) / 1152921504606846976, (-611520368189127 : ℚ) / 576460752303423488⟩, ⟨(42492417355525 : ℚ) / 144115188075855872, (510394959897485 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step50_accepted : step50.check = true := by
  apply step50.check_of_parts ABCFlow.Leg3Trace.Q2.step50_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2

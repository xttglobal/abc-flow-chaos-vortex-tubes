/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState51
import ABCFlow.Leg3Data.Q0TangentState50
import ABCFlow.Leg3Trace.Q0Step50

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step50 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step50
  inputBox := box50
  outputBox := box51
  tubeBox := ![![⟨(157700921898645 : ℚ) / 1152921504606846976, (11543434848681 : ℚ) / 72057594037927936⟩, ⟨(-142178631067667 : ℚ) / 1152921504606846976, (-59390118437989 : ℚ) / 576460752303423488⟩, ⟨(57354977928145 : ℚ) / 576460752303423488, (135673944152435 : ℚ) / 1152921504606846976⟩], ![⟨(237072888317989 : ℚ) / 288230376151711744, (1118910184557577 : ℚ) / 1152921504606846976⟩, ⟨(-1351075658246475 : ℚ) / 1152921504606846976, (-1219293400593201 : ℚ) / 1152921504606846976⟩, ⟨(338316467682399 : ℚ) / 1152921504606846976, (508214501717501 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step50_accepted : step50.check = true := by
  apply step50.check_of_parts ABCFlow.Leg3Trace.Q0.step50_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState47
import ABCFlow.Leg2Data.Q2TangentState46
import ABCFlow.Leg2Trace.Q2Step46

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step46 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step46
  inputBox := box46
  outputBox := box47
  tubeBox := ![![⟨(89748768894353 : ℚ) / 1152921504606846976, (105203180864689 : ℚ) / 1152921504606846976⟩, ⟨(-36928458920451 : ℚ) / 576460752303423488, (-15348570102773 : ℚ) / 288230376151711744⟩, ⟨(62837208228371 : ℚ) / 1152921504606846976, (74306786139457 : ℚ) / 1152921504606846976⟩], ![⟨(125099628309173 : ℚ) / 288230376151711744, (148199619035921 : ℚ) / 288230376151711744⟩, ⟨(-489878025813367 : ℚ) / 576460752303423488, (-57889173401373 : ℚ) / 72057594037927936⟩, ⟨(-17891808340887 : ℚ) / 144115188075855872, (-41846751125131 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step46_accepted : step46.check = true := by
  apply step46.check_of_parts ABCFlow.Leg2Trace.Q2.step46_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2

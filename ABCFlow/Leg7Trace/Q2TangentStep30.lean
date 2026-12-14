/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState31
import ABCFlow.Leg7Data.Q2TangentState30
import ABCFlow.Leg7Trace.Q2Step30

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step30 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step30
  inputBox := box30
  outputBox := box31
  tubeBox := ![![⟨(8792438349413 : ℚ) / 1152921504606846976, (10054220443429 : ℚ) / 1152921504606846976⟩, ⟨(-3105167618247 : ℚ) / 1152921504606846976, (-2460570820211 : ℚ) / 1152921504606846976⟩, ⟨(7046628407687 : ℚ) / 1152921504606846976, (3927956569539 : ℚ) / 576460752303423488⟩], ![⟨(11020729121841 : ℚ) / 1152921504606846976, (4958787280071 : ℚ) / 288230376151711744⟩, ⟨(-816861034589597 : ℚ) / 1152921504606846976, (-198896557681571 : ℚ) / 288230376151711744⟩, ⟨(-46920778040401 : ℚ) / 72057594037927936, (-5745119987771 : ℚ) / 9007199254740992⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step30_accepted : step30.check = true := by
  apply step30.check_of_parts ABCFlow.Leg7Trace.Q2.step30_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

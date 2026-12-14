/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState26
import ABCFlow.Leg2Data.Q0TangentState25
import ABCFlow.Leg2Trace.Q0Step25

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step25 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step25
  inputBox := box25
  outputBox := box26
  tubeBox := ![![⟨(2178110128075 : ℚ) / 576460752303423488, (4947845258677 : ℚ) / 1152921504606846976⟩, ⟨(-443616557143 : ℚ) / 576460752303423488, (-340707977159 : ℚ) / 576460752303423488⟩, ⟨(3998528348531 : ℚ) / 1152921504606846976, (4416551579105 : ℚ) / 1152921504606846976⟩], ![⟨(-6827555692499 : ℚ) / 288230376151711744, (-19222922414429 : ℚ) / 1152921504606846976⟩, ⟨(-41882023515353 : ℚ) / 72057594037927936, (-644852622875389 : ℚ) / 1152921504606846976⟩, ⟨(-624715876597517 : ℚ) / 1152921504606846976, (-150461020924791 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step25_accepted : step25.check = true := by
  apply step25.check_of_parts ABCFlow.Leg2Trace.Q0.step25_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0

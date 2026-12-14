/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState40
import ABCFlow.Leg8Data.Q0TangentState39
import ABCFlow.Leg8Trace.Q0Step39

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step39 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step39
  inputBox := box39
  outputBox := box40
  tubeBox := ![![⟨(34526234703923 : ℚ) / 1152921504606846976, (40188495390303 : ℚ) / 1152921504606846976⟩, ⟨(-5657417868791 : ℚ) / 288230376151711744, (-145682594179 : ℚ) / 9007199254740992⟩, ⟨(23701447327933 : ℚ) / 1152921504606846976, (27486251765643 : ℚ) / 1152921504606846976⟩], ![⟨(37363675686339 : ℚ) / 288230376151711744, (22384096924631 : ℚ) / 144115188075855872⟩, ⟨(-203663657359363 : ℚ) / 288230376151711744, (-101269982902133 : ℚ) / 144115188075855872⟩, ⟨(-290882930064309 : ℚ) / 576460752303423488, (-135695626670705 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step39_accepted : step39.check = true := by
  apply step39.check_of_parts ABCFlow.Leg8Trace.Q0.step39_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0

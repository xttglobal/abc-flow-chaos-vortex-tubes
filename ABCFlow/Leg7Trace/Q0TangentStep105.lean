/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState106
import ABCFlow.Leg7Data.Q0TangentState105
import ABCFlow.Leg7Trace.Q0Step105

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step105 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step105
  inputBox := box105
  outputBox := box106
  tubeBox := ![![⟨(-34819631802021 : ℚ) / 288230376151711744, (-6531043562945 : ℚ) / 72057594037927936⟩, ⟨(-402857858285273 : ℚ) / 576460752303423488, (-697553681994891 : ℚ) / 1152921504606846976⟩, ⟨(-874408458481625 : ℚ) / 1152921504606846976, (-762191305109791 : ℚ) / 1152921504606846976⟩], ![⟨(-91569615656445 : ℚ) / 288230376151711744, (-234123644387469 : ℚ) / 1152921504606846976⟩, ⟨(-716795255224653 : ℚ) / 288230376151711744, (-2469280615467163 : ℚ) / 1152921504606846976⟩, ⟨(-3003089252405593 : ℚ) / 1152921504606846976, (-2598516556845411 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step105_accepted : step105.check = true := by
  apply step105.check_of_parts ABCFlow.Leg7Trace.Q0.step105_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

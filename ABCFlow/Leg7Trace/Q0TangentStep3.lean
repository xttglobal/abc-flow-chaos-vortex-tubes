/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState4
import ABCFlow.Leg7Data.Q0TangentState3
import ABCFlow.Leg7Trace.Q0Step3

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step3 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step3
  inputBox := box3
  outputBox := box4
  tubeBox := ![![⟨(-778473119295 : ℚ) / 1152921504606846976, (-90540517079 : ℚ) / 144115188075855872⟩, ⟨(-32350296071 : ℚ) / 18014398509481984, (-498947461563 : ℚ) / 288230376151711744⟩, ⟨(164383332619 : ℚ) / 288230376151711744, (870498263057 : ℚ) / 1152921504606846976⟩], ![⟨(-375405037583269 : ℚ) / 1152921504606846976, (-371045644213691 : ℚ) / 1152921504606846976⟩, ⟨(-1629129836793 : ℚ) / 288230376151711744, (10466686892609 : ℚ) / 288230376151711744⟩, ⟨(-30292430250735 : ℚ) / 576460752303423488, (-43300672244819 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step3_accepted : step3.check = true := by
  apply step3.check_of_parts ABCFlow.Leg7Trace.Q0.step3_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState27
import ABCFlow.Leg7Data.Q0TangentState26
import ABCFlow.Leg7Trace.Q0Step26

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step26 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step26
  inputBox := box26
  outputBox := box27
  tubeBox := ![![⟨(5249677817693 : ℚ) / 1152921504606846976, (1489802398233 : ℚ) / 288230376151711744⟩, ⟨(-593374596729 : ℚ) / 576460752303423488, (-461600627237 : ℚ) / 576460752303423488⟩, ⟨(4676326018451 : ℚ) / 1152921504606846976, (1292251572331 : ℚ) / 288230376151711744⟩], ![⟨(-4991627106401 : ℚ) / 288230376151711744, (-6150688070521 : ℚ) / 576460752303423488⟩, ⟨(-729000298089309 : ℚ) / 1152921504606846976, (-175228861470943 : ℚ) / 288230376151711744⟩, ⟨(-684615636946851 : ℚ) / 1152921504606846976, (-659512642589881 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step26_accepted : step26.check = true := by
  apply step26.check_of_parts ABCFlow.Leg7Trace.Q0.step26_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

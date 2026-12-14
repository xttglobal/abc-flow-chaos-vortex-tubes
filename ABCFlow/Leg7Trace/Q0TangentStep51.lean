/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState52
import ABCFlow.Leg7Data.Q0TangentState51
import ABCFlow.Leg7Trace.Q0Step51

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step51 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step51
  inputBox := box51
  outputBox := box52
  tubeBox := ![![⟨(202978775131735 : ℚ) / 1152921504606846976, (237725109150853 : ℚ) / 1152921504606846976⟩, ⟨(-182872392093355 : ℚ) / 1152921504606846976, (-152796541826809 : ℚ) / 1152921504606846976⟩, ⟨(73523153746093 : ℚ) / 576460752303423488, (86985595990403 : ℚ) / 576460752303423488⟩], ![⟨(1052964932731323 : ℚ) / 1152921504606846976, (1242607206593803 : ℚ) / 1152921504606846976⟩, ⟨(-1496197175671315 : ℚ) / 1152921504606846976, (-674817048824429 : ℚ) / 576460752303423488⟩, ⟨(186008970893203 : ℚ) / 576460752303423488, (280046280988547 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step51_accepted : step51.check = true := by
  apply step51.check_of_parts ABCFlow.Leg7Trace.Q0.step51_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

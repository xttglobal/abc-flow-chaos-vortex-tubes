/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState10
import ABCFlow.Leg7Data.Q0TangentState9
import ABCFlow.Leg7Trace.Q0Step9

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step9 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step9
  inputBox := box9
  outputBox := box10
  tubeBox := ![![⟨(-13395851011 : ℚ) / 576460752303423488, (175772989761 : ℚ) / 1152921504606846976⟩, ⟨(-1612199642685 : ℚ) / 1152921504606846976, (-719981282921 : ℚ) / 576460752303423488⟩, ⟨(1316598956407 : ℚ) / 1152921504606846976, (340434343969 : ℚ) / 288230376151711744⟩], ![⟨(-284058661046097 : ℚ) / 1152921504606846976, (-258005015379051 : ℚ) / 1152921504606846976⟩, ⟨(-238900692459267 : ℚ) / 1152921504606846976, (-205090034672171 : ℚ) / 1152921504606846976⟩, ⟨(-26439320983295 : ℚ) / 144115188075855872, (-182542291324371 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step9_accepted : step9.check = true := by
  apply step9.check_of_parts ABCFlow.Leg7Trace.Q0.step9_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

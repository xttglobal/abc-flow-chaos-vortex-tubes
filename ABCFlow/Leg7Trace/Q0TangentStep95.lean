/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState96
import ABCFlow.Leg7Data.Q0TangentState95
import ABCFlow.Leg7Trace.Q0Step95

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step95 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step95
  inputBox := box95
  outputBox := box96
  tubeBox := ![![⟨(-31343771344773 : ℚ) / 144115188075855872, (-212500726185979 : ℚ) / 1152921504606846976⟩, ⟨(-1315346325669959 : ℚ) / 1152921504606846976, (-1210656987542675 : ℚ) / 1152921504606846976⟩, ⟨(-677425445493137 : ℚ) / 576460752303423488, (-1249513242837081 : ℚ) / 1152921504606846976⟩], ![⟨(-109370673506929 : ℚ) / 144115188075855872, (-753050343544793 : ℚ) / 1152921504606846976⟩, ⟨(-582041558666731 : ℚ) / 144115188075855872, (-1066650360406263 : ℚ) / 288230376151711744⟩, ⟨(-4629689858900621 : ℚ) / 1152921504606846976, (-33030825934379 : ℚ) / 9007199254740992⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step95_accepted : step95.check = true := by
  apply step95.check_of_parts ABCFlow.Leg7Trace.Q0.step95_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState109
import ABCFlow.Leg7Data.Q1TangentState108
import ABCFlow.Leg7Trace.Q1Step108

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step108 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step108
  inputBox := box108
  outputBox := box109
  tubeBox := ![![⟨(-26100718345945 : ℚ) / 576460752303423488, (-5792720331001 : ℚ) / 288230376151711744⟩, ⟨(-276253079856717 : ℚ) / 576460752303423488, (-236007573951985 : ℚ) / 576460752303423488⟩, ⟨(-19180529453515 : ℚ) / 36028797018963968, (-531404071685819 : ℚ) / 1152921504606846976⟩], ![⟨(-439895187055 : ℚ) / 9007199254740992, (12616831677573 : ℚ) / 288230376151711744⟩, ⟨(-1982176020818139 : ℚ) / 1152921504606846976, (-420330102108665 : ℚ) / 288230376151711744⟩, ⟨(-1063183541005585 : ℚ) / 576460752303423488, (-1830735745072455 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step108_accepted : step108.check = true := by
  apply step108.check_of_parts ABCFlow.Leg7Trace.Q1.step108_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1

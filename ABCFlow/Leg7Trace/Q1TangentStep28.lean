/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState29
import ABCFlow.Leg7Data.Q1TangentState28
import ABCFlow.Leg7Trace.Q1Step28

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step28 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step28
  inputBox := box28
  outputBox := box29
  tubeBox := ![![⟨(846242685713 : ℚ) / 144115188075855872, (7711811587093 : ℚ) / 1152921504606846976⟩, ⟨(-1942102871691 : ℚ) / 1152921504606846976, (-759895737807 : ℚ) / 576460752303423488⟩, ⟨(5718396838245 : ℚ) / 1152921504606846976, (6343243213585 : ℚ) / 1152921504606846976⟩], ![⟨(-4875711166299 : ℚ) / 1152921504606846976, (2955476315713 : ℚ) / 1152921504606846976⟩, ⟨(-388576578474139 : ℚ) / 576460752303423488, (-751935810617145 : ℚ) / 1152921504606846976⟩, ⟨(-723841237004291 : ℚ) / 1152921504606846976, (-175692432234503 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step28_accepted : step28.check = true := by
  apply step28.check_of_parts ABCFlow.Leg7Trace.Q1.step28_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1

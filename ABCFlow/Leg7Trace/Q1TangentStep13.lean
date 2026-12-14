/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState14
import ABCFlow.Leg7Data.Q1TangentState13
import ABCFlow.Leg7Trace.Q1Step13

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step13 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step13
  inputBox := box13
  outputBox := box14
  tubeBox := ![![⟨(796254162467 : ℚ) / 1152921504606846976, (1006936427131 : ℚ) / 1152921504606846976⟩, ⟨(-960686239049 : ℚ) / 1152921504606846976, (-805788803859 : ℚ) / 1152921504606846976⟩, ⟨(764765165735 : ℚ) / 576460752303423488, (12654894325 : ℚ) / 9007199254740992⟩], ![⟨(-92961345052437 : ℚ) / 576460752303423488, (-162709858182393 : ℚ) / 1152921504606846976⟩, ⟨(-351437273699229 : ℚ) / 1152921504606846976, (-20219105015449 : ℚ) / 72057594037927936⟩, ⟨(-5094054624837 : ℚ) / 18014398509481984, (-9294726100523 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step13_accepted : step13.check = true := by
  apply step13.check_of_parts ABCFlow.Leg7Trace.Q1.step13_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1

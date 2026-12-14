/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState76
import ABCFlow.Leg3Data.Q1TangentState75
import ABCFlow.Leg3Trace.Q1Step75

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step75 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step75
  inputBox := box75
  outputBox := box76
  tubeBox := ![![⟨(82933262617167 : ℚ) / 576460752303423488, (92735421706125 : ℚ) / 576460752303423488⟩, ⟨(-198735367234057 : ℚ) / 1152921504606846976, (-185765439625671 : ℚ) / 1152921504606846976⟩, ⟨(-21168096160677 : ℚ) / 288230376151711744, (-51387949085473 : ℚ) / 1152921504606846976⟩], ![⟨(23755599120441 : ℚ) / 36028797018963968, (448210718648085 : ℚ) / 576460752303423488⟩, ⟨(-1194920421689649 : ℚ) / 1152921504606846976, (-538124509763797 : ℚ) / 576460752303423488⟩, ⟨(-11313752429903 : ℚ) / 576460752303423488, (79540920868263 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step75_accepted : step75.check = true := by
  apply step75.check_of_parts ABCFlow.Leg3Trace.Q1.step75_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1

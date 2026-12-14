/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState49
import ABCFlow.Leg3Data.Q3TangentState48
import ABCFlow.Leg3Trace.Q3Step48

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step48 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step48
  inputBox := box48
  outputBox := box49
  tubeBox := ![![⟨(114691082190803 : ℚ) / 1152921504606846976, (134495124833869 : ℚ) / 1152921504606846976⟩, ⟨(-99007631082327 : ℚ) / 1152921504606846976, (-10307254871017 : ℚ) / 144115188075855872⟩, ⟨(81790981674753 : ℚ) / 1152921504606846976, (96860023312359 : ℚ) / 1152921504606846976⟩], ![⟨(343226939118127 : ℚ) / 576460752303423488, (812055916752411 : ℚ) / 1152921504606846976⟩, ⟨(-140259644278029 : ℚ) / 144115188075855872, (-1036286388314579 : ℚ) / 1152921504606846976⟩, ⟨(31539658137023 : ℚ) / 576460752303423488, (193708208750359 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step48_accepted : step48.check = true := by
  apply step48.check_of_parts ABCFlow.Leg3Trace.Q3.step48_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3

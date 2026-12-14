/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState58
import ABCFlow.Leg7Data.Q1TangentState57
import ABCFlow.Leg7Trace.Q1Step57

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step57 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step57
  inputBox := box57
  outputBox := box58
  tubeBox := ![![⟨(247956169739021 : ℚ) / 576460752303423488, (17605756741271 : ℚ) / 36028797018963968⟩, ⟨(-121561902873189 : ℚ) / 288230376151711744, (-420506525026891 : ℚ) / 1152921504606846976⟩, ⟨(94541270553309 : ℚ) / 288230376151711744, (216063050412247 : ℚ) / 576460752303423488⟩], ![⟨(1320317579750707 : ℚ) / 576460752303423488, (1507151794155663 : ℚ) / 576460752303423488⟩, ⟨(-1541914805914293 : ℚ) / 576460752303423488, (-1362985106687517 : ℚ) / 576460752303423488⟩, ⟨(950859762446705 : ℚ) / 576460752303423488, (2252753595152281 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step57_accepted : step57.check = true := by
  apply step57.check_of_parts ABCFlow.Leg7Trace.Q1.step57_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1

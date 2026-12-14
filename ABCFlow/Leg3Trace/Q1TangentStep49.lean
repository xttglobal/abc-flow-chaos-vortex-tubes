/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState50
import ABCFlow.Leg3Data.Q1TangentState49
import ABCFlow.Leg3Trace.Q1Step49

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step49 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step49
  inputBox := box49
  outputBox := box50
  tubeBox := ![![⟨(8409205906077 : ℚ) / 72057594037927936, (157720892172499 : ℚ) / 1152921504606846976⟩, ⟨(-59395576350947 : ℚ) / 576460752303423488, (-99066524445623 : ℚ) / 1152921504606846976⟩, ⟨(96904146722219 : ℚ) / 1152921504606846976, (114728754497565 : ℚ) / 1152921504606846976⟩], ![⟨(806397473112355 : ℚ) / 1152921504606846976, (952932284774089 : ℚ) / 1152921504606846976⟩, ⟨(-1223602745892337 : ℚ) / 1152921504606846976, (-558307954532341 : ℚ) / 576460752303423488⟩, ⟨(23942892094421 : ℚ) / 144115188075855872, (340461147404953 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step49_accepted : step49.check = true := by
  apply step49.check_of_parts ABCFlow.Leg3Trace.Q1.step49_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1

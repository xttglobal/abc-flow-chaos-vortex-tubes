/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState90
import ABCFlow.Leg7Data.Q1TangentState89
import ABCFlow.Leg7Trace.Q1Step89

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step89 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step89
  inputBox := box89
  outputBox := box90
  tubeBox := ![![⟨(-1776148049585 : ℚ) / 72057594037927936, (4379345128147 : ℚ) / 1152921504606846976⟩, ⟨(-88994056652821 : ℚ) / 144115188075855872, (-311946223953951 : ℚ) / 576460752303423488⟩, ⟨(-763475096003337 : ℚ) / 1152921504606846976, (-679465814930499 : ℚ) / 1152921504606846976⟩], ![⟨(-90427436232747 : ℚ) / 576460752303423488, (-70044916851573 : ℚ) / 1152921504606846976⟩, ⟨(-324058745613457 : ℚ) / 144115188075855872, (-1137801336551715 : ℚ) / 576460752303423488⟩, ⟨(-2545155374430449 : ℚ) / 1152921504606846976, (-1113602424012671 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step89_accepted : step89.check = true := by
  apply step89.check_of_parts ABCFlow.Leg7Trace.Q1.step89_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1

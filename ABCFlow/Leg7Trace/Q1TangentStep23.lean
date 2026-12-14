/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState24
import ABCFlow.Leg7Data.Q1TangentState23
import ABCFlow.Leg7Trace.Q1Step23

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step23 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step23
  inputBox := box23
  outputBox := box24
  tubeBox := ![![⟨(226195674107 : ℚ) / 72057594037927936, (4093563568003 : ℚ) / 1152921504606846976⟩, ⟨(-286720165743 : ℚ) / 576460752303423488, (-469023283871 : ℚ) / 1152921504606846976⟩, ⟨(872291950767 : ℚ) / 288230376151711744, (480453397661 : ℚ) / 144115188075855872⟩], ![⟨(-43778935185545 : ℚ) / 1152921504606846976, (-34877218606407 : ℚ) / 1152921504606846976⟩, ⟨(-646028000029481 : ℚ) / 1152921504606846976, (-153932782892789 : ℚ) / 288230376151711744⟩, ⟨(-610464739843065 : ℚ) / 1152921504606846976, (-582118418257699 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step23_accepted : step23.check = true := by
  apply step23.check_of_parts ABCFlow.Leg7Trace.Q1.step23_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1

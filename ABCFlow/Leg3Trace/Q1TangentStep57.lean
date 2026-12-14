/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState58
import ABCFlow.Leg3Data.Q1TangentState57
import ABCFlow.Leg3Trace.Q1Step57

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step57 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step57
  inputBox := box57
  outputBox := box58
  tubeBox := ![![⟨(436401122524415 : ℚ) / 1152921504606846976, (489011769104677 : ℚ) / 1152921504606846976⟩, ⟨(-214764626295529 : ℚ) / 576460752303423488, (-5889479777123 : ℚ) / 18014398509481984⟩, ⟨(335481357949921 : ℚ) / 1152921504606846976, (94414248399309 : ℚ) / 288230376151711744⟩], ![⟨(1350092344854387 : ℚ) / 576460752303423488, (3038402750808549 : ℚ) / 1152921504606846976⟩, ⟨(-1550835125211929 : ℚ) / 576460752303423488, (-2768772346093357 : ℚ) / 1152921504606846976⟩, ⟨(506540638266271 : ℚ) / 288230376151711744, (2345262705234493 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step57_accepted : step57.check = true := by
  apply step57.check_of_parts ABCFlow.Leg3Trace.Q1.step57_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1

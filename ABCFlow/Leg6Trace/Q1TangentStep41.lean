/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState42
import ABCFlow.Leg6Data.Q1TangentState41
import ABCFlow.Leg6Trace.Q1Step41

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step41 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step41
  inputBox := box41
  outputBox := box42
  tubeBox := ![![⟨(3689357905341 : ℚ) / 288230376151711744, (15507667393601 : ℚ) / 1152921504606846976⟩, ⟨(-12330507844477 : ℚ) / 576460752303423488, (-23494316239633 : ℚ) / 1152921504606846976⟩, ⟨(2507511211005 : ℚ) / 576460752303423488, (7034588915593 : ℚ) / 1152921504606846976⟩], ![⟨(9159263916609 : ℚ) / 72057594037927936, (41799801794731 : ℚ) / 288230376151711744⟩, ⟨(58596675521841 : ℚ) / 288230376151711744, (304995699087063 : ℚ) / 1152921504606846976⟩, ⟨(307864116815565 : ℚ) / 576460752303423488, (666707216113271 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step41_accepted : step41.check = true := by
  apply step41.check_of_parts ABCFlow.Leg6Trace.Q1.step41_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

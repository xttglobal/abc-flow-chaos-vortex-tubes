/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState29
import ABCFlow.Leg2Data.Q2TangentState28
import ABCFlow.Leg2Trace.Q2Step28

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step28 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step28
  inputBox := box28
  outputBox := box29
  tubeBox := ![![⟨(6405146785933 : ℚ) / 1152921504606846976, (7312123937769 : ℚ) / 1152921504606846976⟩, ⟨(-1916402670469 : ℚ) / 1152921504606846976, (-745208837813 : ℚ) / 576460752303423488⟩, ⟨(1352100963483 : ℚ) / 288230376151711744, (6007172695917 : ℚ) / 1152921504606846976⟩], ![⟨(-3779527364631 : ℚ) / 1152921504606846976, (4389850923077 : ℚ) / 1152921504606846976⟩, ⟨(-45742167376699 : ℚ) / 72057594037927936, (-711074273912375 : ℚ) / 1152921504606846976⟩, ⟨(-673736777812329 : ℚ) / 1152921504606846976, (-641784802769 : ℚ) / 1125899906842624⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step28_accepted : step28.check = true := by
  apply step28.check_of_parts ABCFlow.Leg2Trace.Q2.step28_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2

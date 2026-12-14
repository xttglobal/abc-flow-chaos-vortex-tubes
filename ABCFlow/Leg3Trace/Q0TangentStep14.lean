/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState15
import ABCFlow.Leg3Data.Q0TangentState14
import ABCFlow.Leg3Trace.Q0Step14

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step14 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step14
  inputBox := box14
  outputBox := box15
  tubeBox := ![![⟨(434951787409 : ℚ) / 576460752303423488, (527683277043 : ℚ) / 576460752303423488⟩, ⟨(-336410783685 : ℚ) / 576460752303423488, (-550898733043 : ℚ) / 1152921504606846976⟩, ⟨(1414487955157 : ℚ) / 1152921504606846976, (378305857607 : ℚ) / 288230376151711744⟩], ![⟨(-166150092464745 : ℚ) / 1152921504606846976, (-36137455251931 : ℚ) / 288230376151711744⟩, ⟨(-94354825756383 : ℚ) / 288230376151711744, (-43850622049605 : ℚ) / 144115188075855872⟩, ⟨(-343520577804409 : ℚ) / 1152921504606846976, (-315615086495807 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step14_accepted : step14.check = true := by
  apply step14.check_of_parts ABCFlow.Leg3Trace.Q0.step14_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0

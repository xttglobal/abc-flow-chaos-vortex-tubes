/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState33
import ABCFlow.Leg7Data.Q1TangentState32
import ABCFlow.Leg7Trace.Q1Step32

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step32 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step32
  inputBox := box32
  outputBox := box33
  tubeBox := ![![⟨(1439347656613 : ℚ) / 144115188075855872, (13219470633955 : ℚ) / 1152921504606846976⟩, ⟨(-2424132898681 : ℚ) / 576460752303423488, (-972437805551 : ℚ) / 288230376151711744⟩, ⟨(4391045206609 : ℚ) / 576460752303423488, (9855712063451 : ℚ) / 1152921504606846976⟩], ![⟨(28907336809181 : ℚ) / 1152921504606846976, (39500217063883 : ℚ) / 1152921504606846976⟩, ⟨(-845589325745445 : ℚ) / 1152921504606846976, (-829128032214357 : ℚ) / 1152921504606846976⟩, ⟨(-95144422475603 : ℚ) / 144115188075855872, (-94154037652437 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step32_accepted : step32.check = true := by
  apply step32.check_of_parts ABCFlow.Leg7Trace.Q1.step32_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState20
import ABCFlow.Leg6Data.Q1TangentState19
import ABCFlow.Leg6Trace.Q1Step19

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step19 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step19
  inputBox := box19
  outputBox := box20
  tubeBox := ![![⟨(-17757806160511 : ℚ) / 1152921504606846976, (-2162028643801 : ℚ) / 144115188075855872⟩, ⟨(-6279722876367 : ℚ) / 288230376151711744, (-5885969119743 : ℚ) / 288230376151711744⟩, ⟨(-3786172666997 : ℚ) / 1152921504606846976, (-2611661877187 : ℚ) / 1152921504606846976⟩], ![⟨(-46680076834565 : ℚ) / 288230376151711744, (-41696086387595 : ℚ) / 288230376151711744⟩, ⟨(362844996292921 : ℚ) / 1152921504606846976, (414796173998763 : ℚ) / 1152921504606846976⟩, ⟨(489908515521117 : ℚ) / 1152921504606846976, (556683107685815 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step19_accepted : step19.check = true := by
  apply step19.check_of_parts ABCFlow.Leg6Trace.Q1.step19_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

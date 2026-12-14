/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState3
import ABCFlow.Leg6Trace.Q0TangentStep1
import ABCFlow.Leg6Trace.Q0Step2

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step2 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step2
  inputBox := box2
  outputBox := box3
  tubeBox := ![![⟨(-1558835871591 : ℚ) / 144115188075855872, (-1543239133139 : ℚ) / 144115188075855872⟩, ⟨(-2066332870301 : ℚ) / 576460752303423488, (-2701627290613 : ℚ) / 1152921504606846976⟩, ⟨(288362519049 : ℚ) / 576460752303423488, (867596086857 : ℚ) / 1152921504606846976⟩], ![⟨(-5213197508837 : ℚ) / 1152921504606846976, (-2432054541567 : ℚ) / 1152921504606846976⟩, ⟨(3257425397587 : ℚ) / 36028797018963968, (105026983209149 : ℚ) / 1152921504606846976⟩, ⟨(25982584419673 : ℚ) / 1152921504606846976, (9803768241565 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step2_accepted : step2.check = true := by
  apply step2.check_of_parts ABCFlow.Leg6Trace.Q0.step2_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

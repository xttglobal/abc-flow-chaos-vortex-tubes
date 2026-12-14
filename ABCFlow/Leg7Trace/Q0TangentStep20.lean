/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState21
import ABCFlow.Leg7Data.Q0TangentState20
import ABCFlow.Leg7Trace.Q0Step20

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step20 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step20
  inputBox := box20
  outputBox := box21
  tubeBox := ![![⟨(2500060330781 : ℚ) / 1152921504606846976, (2831833881505 : ℚ) / 1152921504606846976⟩, ⟨(-379741480777 : ℚ) / 1152921504606846976, (-22308230049 : ℚ) / 72057594037927936⟩, ⟨(2629494590115 : ℚ) / 1152921504606846976, (360814296553 : ℚ) / 144115188075855872⟩], ![⟨(-1139453516355 : ℚ) / 18014398509481984, (-61343305996647 : ℚ) / 1152921504606846976⟩, ⟨(-277931852344689 : ℚ) / 576460752303423488, (-525460264391915 : ℚ) / 1152921504606846976⟩, ⟨(-65754608147485 : ℚ) / 144115188075855872, (-497031380317267 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step20_accepted : step20.check = true := by
  apply step20.check_of_parts ABCFlow.Leg7Trace.Q0.step20_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

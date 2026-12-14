/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState11
import ABCFlow.Leg6Data.Q2TangentState10
import ABCFlow.Leg6Trace.Q2Step10

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step10 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step10
  inputBox := box10
  outputBox := box11
  tubeBox := ![![⟨(-7842561926705 : ℚ) / 576460752303423488, (-7572454386335 : ℚ) / 576460752303423488⟩, ⟨(-6756165427081 : ℚ) / 576460752303423488, (-12396087671233 : ℚ) / 1152921504606846976⟩, ⟨(337492379655 : ℚ) / 288230376151711744, (1445787337487 : ℚ) / 1152921504606846976⟩], ![⟨(-26772047479913 : ℚ) / 576460752303423488, (-44576523436209 : ℚ) / 1152921504606846976⟩, ⟨(69628650514119 : ℚ) / 576460752303423488, (9399589331417 : ℚ) / 72057594037927936⟩, ⟨(151707686956359 : ℚ) / 1152921504606846976, (173857827877643 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step10_accepted : step10.check = true := by
  apply step10.check_of_parts ABCFlow.Leg6Trace.Q2.step10_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2

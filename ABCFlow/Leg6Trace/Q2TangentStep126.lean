/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState127
import ABCFlow.Leg6Data.Q2TangentState126
import ABCFlow.Leg6Trace.Q2Step126

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step126 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step126
  inputBox := box126
  outputBox := box127
  tubeBox := ![![⟨(-908672606076615 : ℚ) / 1152921504606846976, (-51704465860835 : ℚ) / 72057594037927936⟩, ⟨(767045909139651 : ℚ) / 1152921504606846976, (419610708568661 : ℚ) / 576460752303423488⟩, ⟨(-620906641765129 : ℚ) / 1152921504606846976, (-266193063646715 : ℚ) / 576460752303423488⟩], ![⟨(870242091496477 : ℚ) / 288230376151711744, (3902243150636815 : ℚ) / 1152921504606846976⟩, ⟨(-536507047282823 : ℚ) / 144115188075855872, (-243182682856877 : ℚ) / 72057594037927936⟩, ⟨(363423355736557 : ℚ) / 144115188075855872, (3274080831244551 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step126_accepted : step126.check = true := by
  apply step126.check_of_parts ABCFlow.Leg6Trace.Q2.step126_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2

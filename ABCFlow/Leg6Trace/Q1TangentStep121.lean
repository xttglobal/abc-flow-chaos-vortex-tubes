/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState122
import ABCFlow.Leg6Data.Q1TangentState121
import ABCFlow.Leg6Trace.Q1Step121

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step121 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step121
  inputBox := box121
  outputBox := box122
  tubeBox := ![![⟨(-509721322900247 : ℚ) / 576460752303423488, (-59382177726785 : ℚ) / 72057594037927936⟩, ⟨(51734057597957 : ℚ) / 72057594037927936, (903811958115315 : ℚ) / 1152921504606846976⟩, ⟨(-770025307055677 : ℚ) / 1152921504606846976, (-90066841313745 : ℚ) / 144115188075855872⟩], ![⟨(1045747972313989 : ℚ) / 288230376151711744, (4505988581242945 : ℚ) / 1152921504606846976⟩, ⟨(-2372134974343293 : ℚ) / 576460752303423488, (-4397325410632367 : ℚ) / 1152921504606846976⟩, ⟨(3358721917383295 : ℚ) / 1152921504606846976, (1841611999776595 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step121_accepted : step121.check = true := by
  apply step121.check_of_parts ABCFlow.Leg6Trace.Q1.step121_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

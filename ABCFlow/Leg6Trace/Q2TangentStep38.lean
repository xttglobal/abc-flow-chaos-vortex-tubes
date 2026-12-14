/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState39
import ABCFlow.Leg6Data.Q2TangentState38
import ABCFlow.Leg6Trace.Q2Step38

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step38 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step38
  inputBox := box38
  outputBox := box39
  tubeBox := ![![⟨(4025727628785 : ℚ) / 288230376151711744, (2051633338483 : ℚ) / 144115188075855872⟩, ⟨(-14491624569517 : ℚ) / 576460752303423488, (-13481994126941 : ℚ) / 576460752303423488⟩, ⟨(-1601103869305 : ℚ) / 1152921504606846976, (499537151131 : ℚ) / 576460752303423488⟩], ![⟨(8329063144077 : ℚ) / 144115188075855872, (6589762529733 : ℚ) / 72057594037927936⟩, ⟨(111225718397731 : ℚ) / 288230376151711744, (539113142325661 : ℚ) / 1152921504606846976⟩, ⟨(767384753773413 : ℚ) / 1152921504606846976, (421824414255751 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step38_accepted : step38.check = true := by
  apply step38.check_of_parts ABCFlow.Leg6Trace.Q2.step38_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2

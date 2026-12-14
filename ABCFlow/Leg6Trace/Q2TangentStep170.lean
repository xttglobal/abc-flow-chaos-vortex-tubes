/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState171
import ABCFlow.Leg6Data.Q2TangentState170
import ABCFlow.Leg6Trace.Q2Step170

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step170 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step170
  inputBox := box170
  outputBox := box171
  tubeBox := ![![⟨(-25892180364817 : ℚ) / 1152921504606846976, (1998539039233 : ℚ) / 288230376151711744⟩, ⟨(249347702707523 : ℚ) / 576460752303423488, (294897025477061 : ℚ) / 576460752303423488⟩, ⟨(577118135453517 : ℚ) / 1152921504606846976, (333327439854815 : ℚ) / 576460752303423488⟩], ![⟨(99997896739585 : ℚ) / 576460752303423488, (72938065823547 : ℚ) / 288230376151711744⟩, ⟨(-192764846344737 : ℚ) / 144115188075855872, (-160141911731125 : ℚ) / 144115188075855872⟩, ⟨(-1598231030284127 : ℚ) / 1152921504606846976, (-1360463447967155 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step170_accepted : step170.check = true := by
  apply step170.check_of_parts ABCFlow.Leg6Trace.Q2.step170_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState102
import ABCFlow.Leg7Data.Q1TangentState101
import ABCFlow.Leg7Trace.Q1Step101

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step101 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step101
  inputBox := box101
  outputBox := box102
  tubeBox := ![![⟨(-64717570560925 : ℚ) / 288230376151711744, (-230419471598967 : ℚ) / 1152921504606846976⟩, ⟨(-609381977244751 : ℚ) / 576460752303423488, (-1109000903703761 : ℚ) / 1152921504606846976⟩, ⟨(-322933351918323 : ℚ) / 288230376151711744, (-591908588607471 : ℚ) / 576460752303423488⟩], ![⟨(-821129535283081 : ℚ) / 1152921504606846976, (-350790287625021 : ℚ) / 576460752303423488⟩, ⟨(-16922623513611 : ℚ) / 4503599627370496, (-3919990963677433 : ℚ) / 1152921504606846976⟩, ⟨(-4455070464846677 : ℚ) / 1152921504606846976, (-2026979692536235 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step101_accepted : step101.check = true := by
  apply step101.check_of_parts ABCFlow.Leg7Trace.Q1.step101_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1

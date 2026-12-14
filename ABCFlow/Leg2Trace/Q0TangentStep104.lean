/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState105
import ABCFlow.Leg2Data.Q0TangentState104
import ABCFlow.Leg2Trace.Q0Step104

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step104 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step104
  inputBox := box104
  outputBox := box105
  tubeBox := ![![⟨(-28101458556115 : ℚ) / 288230376151711744, (-42117614788691 : ℚ) / 576460752303423488⟩, ⟨(-326230472086309 : ℚ) / 576460752303423488, (-141314484686677 : ℚ) / 288230376151711744⟩, ⟨(-177387153119503 : ℚ) / 288230376151711744, (-619085068997421 : ℚ) / 1152921504606846976⟩], ![⟨(-10029076704459 : ℚ) / 36028797018963968, (-205684361498967 : ℚ) / 1152921504606846976⟩, ⟨(-1263058361183597 : ℚ) / 576460752303423488, (-2179082307268461 : ℚ) / 1152921504606846976⟩, ⟨(-664034228042217 : ℚ) / 288230376151711744, (-2303915350033049 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step104_accepted : step104.check = true := by
  apply step104.check_of_parts ABCFlow.Leg2Trace.Q0.step104_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0

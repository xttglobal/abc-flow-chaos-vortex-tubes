/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState119
import ABCFlow.Leg7Data.Q2TangentState118
import ABCFlow.Leg7Trace.Q2Step118

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step118 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step118
  inputBox := box118
  outputBox := box119
  tubeBox := ![![⟨(155324215183613 : ℚ) / 1152921504606846976, (93621700999599 : ℚ) / 576460752303423488⟩, ⟨(-36172013130349 : ℚ) / 576460752303423488, (-25202721195651 : ℚ) / 1152921504606846976⟩, ⟨(-40590977752059 : ℚ) / 144115188075855872, (-77251323950795 : ℚ) / 288230376151711744⟩], ![⟨(174144648779111 : ℚ) / 288230376151711744, (420069738558975 : ℚ) / 576460752303423488⟩, ⟨(-90146195498275 : ℚ) / 576460752303423488, (11657699137 : ℚ) / 562949953421312⟩, ⟨(-1291904507918537 : ℚ) / 1152921504606846976, (-595610078425885 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step118_accepted : step118.check = true := by
  apply step118.check_of_parts ABCFlow.Leg7Trace.Q2.step118_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

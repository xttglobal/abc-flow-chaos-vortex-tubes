/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState114
import ABCFlow.Leg7Data.Q1TangentState113
import ABCFlow.Leg7Trace.Q1Step113

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step113 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step113
  inputBox := box113
  outputBox := box114
  tubeBox := ![![⟨(55697483635951 : ℚ) / 1152921504606846976, (76386436900141 : ℚ) / 1152921504606846976⟩, ⟨(-273766793851075 : ℚ) / 1152921504606846976, (-224740305320671 : ℚ) / 1152921504606846976⟩, ⟨(-92136700378561 : ℚ) / 288230376151711744, (-333341876985387 : ℚ) / 1152921504606846976⟩], ![⟨(40284513007039 : ℚ) / 144115188075855872, (200654587993199 : ℚ) / 576460752303423488⟩, ⟨(-965280156432493 : ℚ) / 1152921504606846976, (-385671446645037 : ℚ) / 576460752303423488⟩, ⟨(-1319753332229927 : ℚ) / 1152921504606846976, (-1196693315757355 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step113_accepted : step113.check = true := by
  apply step113.check_of_parts ABCFlow.Leg7Trace.Q1.step113_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1

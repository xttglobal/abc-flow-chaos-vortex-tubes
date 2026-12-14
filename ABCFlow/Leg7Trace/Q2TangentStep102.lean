/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState103
import ABCFlow.Leg7Data.Q2TangentState102
import ABCFlow.Leg7Trace.Q2Step102

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step102 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step102
  inputBox := box102
  outputBox := box103
  tubeBox := ![![⟨(-234040653835801 : ℚ) / 1152921504606846976, (-25133306928067 : ℚ) / 144115188075855872⟩, ⟨(-140243023103893 : ℚ) / 144115188075855872, (-1005059696760365 : ℚ) / 1152921504606846976⟩, ⟨(-149634514271665 : ℚ) / 144115188075855872, (-1079385273315063 : ℚ) / 1152921504606846976⟩], ![⟨(-181456909527645 : ℚ) / 288230376151711744, (-148177527827327 : ℚ) / 288230376151711744⟩, ⟨(-4010712633082283 : ℚ) / 1152921504606846976, (-223338210295763 : ℚ) / 72057594037927936⟩, ⟨(-64815353508223 : ℚ) / 18014398509481984, (-1856634342088105 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step102_accepted : step102.check = true := by
  apply step102.check_of_parts ABCFlow.Leg7Trace.Q2.step102_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

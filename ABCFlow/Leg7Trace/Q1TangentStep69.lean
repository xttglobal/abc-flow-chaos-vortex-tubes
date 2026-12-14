/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState70
import ABCFlow.Leg7Data.Q1TangentState69
import ABCFlow.Leg7Trace.Q1Step69

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step69 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step69
  inputBox := box69
  outputBox := box70
  tubeBox := ![![⟨(115117903251045 : ℚ) / 288230376151711744, (525206778120959 : ℚ) / 1152921504606846976⟩, ⟨(-507692076117347 : ℚ) / 1152921504606846976, (-111636394225445 : ℚ) / 288230376151711744⟩, ⟨(241119024131279 : ℚ) / 1152921504606846976, (312119073367683 : ℚ) / 1152921504606846976⟩], ![⟨(2282433835572609 : ℚ) / 1152921504606846976, (1331672799312329 : ℚ) / 576460752303423488⟩, ⟨(-2955840826587171 : ℚ) / 1152921504606846976, (-322177111161461 : ℚ) / 144115188075855872⟩, ⟨(1689931417224153 : ℚ) / 1152921504606846976, (1029067717233511 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step69_accepted : step69.check = true := by
  apply step69.check_of_parts ABCFlow.Leg7Trace.Q1.step69_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1

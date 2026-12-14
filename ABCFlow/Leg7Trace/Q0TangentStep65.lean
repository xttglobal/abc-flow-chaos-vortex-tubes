/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState66
import ABCFlow.Leg7Data.Q0TangentState65
import ABCFlow.Leg7Trace.Q0Step65

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step65 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step65
  inputBox := box65
  outputBox := box66
  tubeBox := ![![⟨(174589778778925 : ℚ) / 288230376151711744, (749651375258075 : ℚ) / 1152921504606846976⟩, ⟨(-355352908412301 : ℚ) / 576460752303423488, (-666861504384415 : ℚ) / 1152921504606846976⟩, ⟨(501640056179031 : ℚ) / 1152921504606846976, (69429019080175 : ℚ) / 144115188075855872⟩], ![⟨(3648229650310557 : ℚ) / 1152921504606846976, (3957659173283461 : ℚ) / 1152921504606846976⟩, ⟨(-4194024315730267 : ℚ) / 1152921504606846976, (-3912534591052971 : ℚ) / 1152921504606846976⟩, ⟨(2999902229621303 : ℚ) / 1152921504606846976, (3266143984689405 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step65_accepted : step65.check = true := by
  apply step65.check_of_parts ABCFlow.Leg7Trace.Q0.step65_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState129
import ABCFlow.Leg7Data.Q2TangentState128
import ABCFlow.Leg7Trace.Q2Step128

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step128 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step128
  inputBox := box128
  outputBox := box129
  tubeBox := ![![⟨(675546998022801 : ℚ) / 1152921504606846976, (697033481395953 : ℚ) / 1152921504606846976⟩, ⟨(261491320958249 : ℚ) / 576460752303423488, (541553656655563 : ℚ) / 1152921504606846976⟩, ⟨(-780628424079377 : ℚ) / 1152921504606846976, (-378847873489455 : ℚ) / 576460752303423488⟩], ![⟨(2889873126627837 : ℚ) / 1152921504606846976, (3025445453457851 : ℚ) / 1152921504606846976⟩, ⟨(2341359982242313 : ℚ) / 1152921504606846976, (2456663893355655 : ℚ) / 1152921504606846976⟩, ⟨(-849932052957189 : ℚ) / 288230376151711744, (-1626549842156279 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step128_accepted : step128.check = true := by
  apply step128.check_of_parts ABCFlow.Leg7Trace.Q2.step128_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

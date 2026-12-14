/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState75
import ABCFlow.Leg7Data.Q2TangentState74
import ABCFlow.Leg7Trace.Q2Step74

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step74 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step74
  inputBox := box74
  outputBox := box75
  tubeBox := ![![⟨(259016604052235 : ℚ) / 1152921504606846976, (147332227091773 : ℚ) / 576460752303423488⟩, ⟨(-148414423248789 : ℚ) / 576460752303423488, (-133201204958395 : ℚ) / 576460752303423488⟩, ⟨(-28284144804493 : ℚ) / 1152921504606846976, (22289741957331 : ℚ) / 1152921504606846976⟩], ![⟨(1114643773595463 : ℚ) / 1152921504606846976, (1327594734337191 : ℚ) / 1152921504606846976⟩, ⟨(-203890409470841 : ℚ) / 144115188075855872, (-1425013168951739 : ℚ) / 1152921504606846976⟩, ⟨(345416889895231 : ℚ) / 1152921504606846976, (74523199861121 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step74_accepted : step74.check = true := by
  apply step74.check_of_parts ABCFlow.Leg7Trace.Q2.step74_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

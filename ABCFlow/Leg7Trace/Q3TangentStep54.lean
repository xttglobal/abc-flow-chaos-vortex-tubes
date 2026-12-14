/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState55
import ABCFlow.Leg7Data.Q3TangentState54
import ABCFlow.Leg7Trace.Q3Step54

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step54 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step54
  inputBox := box54
  outputBox := box55
  tubeBox := ![![⟨(40375700195909 : ℚ) / 144115188075855872, (93836469726921 : ℚ) / 288230376151711744⟩, ⟨(-76644270077625 : ℚ) / 288230376151711744, (-258691342981269 : ℚ) / 1152921504606846976⟩, ⟨(240757300432235 : ℚ) / 1152921504606846976, (282204917428187 : ℚ) / 1152921504606846976⟩], ![⟨(1713851819622349 : ℚ) / 1152921504606846976, (500935387671705 : ℚ) / 288230376151711744⟩, ⟨(-2139668660325533 : ℚ) / 1152921504606846976, (-1886132123301987 : ℚ) / 1152921504606846976⟩, ⟨(1016325141519757 : ℚ) / 1152921504606846976, (1291806918495155 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step54_accepted : step54.check = true := by
  apply step54.check_of_parts ABCFlow.Leg7Trace.Q3.step54_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3

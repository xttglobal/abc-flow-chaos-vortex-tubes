/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState156
import ABCFlow.Leg6Data.Q2TangentState155
import ABCFlow.Leg6Trace.Q2Step155

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step155 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step155
  inputBox := box155
  outputBox := box156
  tubeBox := ![![⟨(310538448433763 : ℚ) / 1152921504606846976, (181883081134677 : ℚ) / 576460752303423488⟩, ⟨(111285019935125 : ℚ) / 72057594037927936, (1930637715139843 : ℚ) / 1152921504606846976⟩, ⟨(1845098762876299 : ℚ) / 1152921504606846976, (998457370561063 : ℚ) / 576460752303423488⟩], ![⟨(-902856288531673 : ℚ) / 1152921504606846976, (-197051812778793 : ℚ) / 288230376151711744⟩, ⟨(-4870490176015275 : ℚ) / 1152921504606846976, (-2219295790139671 : ℚ) / 576460752303423488⟩, ⟨(-1185144070123201 : ℚ) / 288230376151711744, (-2145001757961679 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step155_accepted : step155.check = true := by
  apply step155.check_of_parts ABCFlow.Leg6Trace.Q2.step155_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2

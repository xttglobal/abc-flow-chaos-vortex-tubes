/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState163
import ABCFlow.Leg6Data.Q2TangentState162
import ABCFlow.Leg6Trace.Q2Step162

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step162 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step162
  inputBox := box162
  outputBox := box163
  tubeBox := ![![⟨(267812587431889 : ℚ) / 1152921504606846976, (316424064409889 : ℚ) / 1152921504606846976⟩, ⟨(1384179345230065 : ℚ) / 1152921504606846976, (1558790410900115 : ℚ) / 1152921504606846976⟩, ⟨(743784429865077 : ℚ) / 576460752303423488, (104139674997643 : ℚ) / 72057594037927936⟩], ![⟨(-606781596851225 : ℚ) / 1152921504606846976, (-113241607810731 : ℚ) / 288230376151711744⟩, ⟨(-1976898746444323 : ℚ) / 576460752303423488, (-3468933414583439 : ℚ) / 1152921504606846976⟩, ⟨(-3972116643148509 : ℚ) / 1152921504606846976, (-3482278374980789 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step162_accepted : step162.check = true := by
  apply step162.check_of_parts ABCFlow.Leg6Trace.Q2.step162_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2

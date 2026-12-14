/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState42
import ABCFlow.Leg6Data.Q0TangentState41
import ABCFlow.Leg6Trace.Q0Step41

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step41 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step41
  inputBox := box41
  outputBox := box42
  tubeBox := ![![⟨(7380510151913 : ℚ) / 576460752303423488, (15510884955561 : ℚ) / 1152921504606846976⟩, ⟨(-24665880407561 : ℚ) / 1152921504606846976, (-23498398703263 : ℚ) / 1152921504606846976⟩, ⟨(2506130579543 : ℚ) / 576460752303423488, (7032457034679 : ℚ) / 1152921504606846976⟩], ![⟨(146573271355341 : ℚ) / 1152921504606846976, (167257026678699 : ℚ) / 1152921504606846976⟩, ⟨(7333630586263 : ℚ) / 36028797018963968, (152658982375977 : ℚ) / 576460752303423488⟩, ⟨(615973300339745 : ℚ) / 1152921504606846976, (666994658900593 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step41_accepted : step41.check = true := by
  apply step41.check_of_parts ABCFlow.Leg6Trace.Q0.step41_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

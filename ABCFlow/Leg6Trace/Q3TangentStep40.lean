/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState41
import ABCFlow.Leg6Data.Q3TangentState40
import ABCFlow.Leg6Trace.Q3Step40

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step40 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step40
  inputBox := box40
  outputBox := box41
  tubeBox := ![![⟨(484140371049 : ℚ) / 36028797018963968, (16009207478501 : ℚ) / 1152921504606846976⟩, ⟨(-25799925830093 : ℚ) / 1152921504606846976, (-24329750020537 : ℚ) / 1152921504606846976⟩, ⟨(1495184769931 : ℚ) / 576460752303423488, (5184820199525 : ℚ) / 1152921504606846976⟩], ![⟨(125917977718119 : ℚ) / 1152921504606846976, (152546513202139 : ℚ) / 1152921504606846976⟩, ⟨(148328003733363 : ℚ) / 576460752303423488, (374923396004681 : ℚ) / 1152921504606846976⟩, ⟨(41120456246661 : ℚ) / 72057594037927936, (717038785812701 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step40_accepted : step40.check = true := by
  apply step40.check_of_parts ABCFlow.Leg6Trace.Q3.step40_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

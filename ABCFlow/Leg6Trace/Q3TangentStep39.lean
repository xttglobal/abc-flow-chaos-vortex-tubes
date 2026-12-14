/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState40
import ABCFlow.Leg6Data.Q3TangentState39
import ABCFlow.Leg6Trace.Q3Step39

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step39 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step39
  inputBox := box39
  outputBox := box40
  tubeBox := ![![⟨(15998748638063 : ℚ) / 1152921504606846976, (16267492691397 : ℚ) / 1152921504606846976⟩, ⟨(-27248832532681 : ℚ) / 1152921504606846976, (-12744871379605 : ℚ) / 576460752303423488⟩, ⟨(791664643141 : ℚ) / 1152921504606846976, (3185522998381 : ℚ) / 1152921504606846976⟩], ![⟨(3103652672255 : ℚ) / 36028797018963968, (16511211166877 : ℚ) / 144115188075855872⟩, ⟨(366638654539073 : ℚ) / 1152921504606846976, (28308612399743 : ℚ) / 72057594037927936⟩, ⟨(88538240032185 : ℚ) / 144115188075855872, (775977907340935 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step39_accepted : step39.check = true := by
  apply step39.check_of_parts ABCFlow.Leg6Trace.Q3.step39_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

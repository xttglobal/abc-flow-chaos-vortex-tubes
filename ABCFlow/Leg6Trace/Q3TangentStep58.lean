/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState59
import ABCFlow.Leg6Data.Q3TangentState58
import ABCFlow.Leg6Trace.Q3Step58

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step58 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step58
  inputBox := box58
  outputBox := box59
  tubeBox := ![![⟨(-63079830487389 : ℚ) / 1152921504606846976, (-25949528332871 : ℚ) / 576460752303423488⟩, ⟨(-47157421360095 : ℚ) / 576460752303423488, (-2581286879137 : ℚ) / 36028797018963968⟩, ⟨(66594659788847 : ℚ) / 1152921504606846976, (18951449646121 : ℚ) / 288230376151711744⟩], ![⟨(-497310115371835 : ℚ) / 1152921504606846976, (-388804959695801 : ℚ) / 1152921504606846976⟩, ⟨(-907319752532645 : ℚ) / 1152921504606846976, (-97692667006089 : ℚ) / 144115188075855872⟩, ⟨(98059970498497 : ℚ) / 144115188075855872, (430612266433019 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step58_accepted : step58.check = true := by
  apply step58.check_of_parts ABCFlow.Leg6Trace.Q3.step58_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

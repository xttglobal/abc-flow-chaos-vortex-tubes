/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState103
import ABCFlow.Leg6Data.Q1TangentState102
import ABCFlow.Leg6Trace.Q1Step102

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step102 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step102
  inputBox := box102
  outputBox := box103
  tubeBox := ![![⟨(-78332726557713 : ℚ) / 1152921504606846976, (-67180287320103 : ℚ) / 1152921504606846976⟩, ⟨(-2284247644317 : ℚ) / 144115188075855872, (-8220379573509 : ℚ) / 1152921504606846976⟩, ⟨(-105220164831359 : ℚ) / 1152921504606846976, (-12466718065741 : ℚ) / 144115188075855872⟩], ![⟨(16389868369245 : ℚ) / 72057594037927936, (311658994721791 : ℚ) / 1152921504606846976⟩, ⟨(-1097745038494331 : ℚ) / 1152921504606846976, (-542963984197341 : ℚ) / 576460752303423488⟩, ⟨(-712119544176695 : ℚ) / 1152921504606846976, (-643828135979101 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step102_accepted : step102.check = true := by
  apply step102.check_of_parts ABCFlow.Leg6Trace.Q1.step102_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

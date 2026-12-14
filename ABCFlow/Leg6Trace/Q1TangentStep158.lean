/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState159
import ABCFlow.Leg6Data.Q1TangentState158
import ABCFlow.Leg6Trace.Q1Step158

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step158 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step158
  inputBox := box158
  outputBox := box159
  tubeBox := ![![⟨(194218562835325 : ℚ) / 576460752303423488, (405496834633349 : ℚ) / 1152921504606846976⟩, ⟨(953418256561149 : ℚ) / 576460752303423488, (1974750834965609 : ℚ) / 1152921504606846976⟩, ⟨(1001364719522893 : ℚ) / 576460752303423488, (1030397312769249 : ℚ) / 576460752303423488⟩], ![⟨(-449526436963 : ℚ) / 562949953421312, (-106586167168927 : ℚ) / 144115188075855872⟩, ⟨(-4961652845700879 : ℚ) / 1152921504606846976, (-590530519815255 : ℚ) / 144115188075855872⟩, ⟨(-4898476330144031 : ℚ) / 1152921504606846976, (-4689599105356929 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step158_accepted : step158.check = true := by
  apply step158.check_of_parts ABCFlow.Leg6Trace.Q1.step158_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

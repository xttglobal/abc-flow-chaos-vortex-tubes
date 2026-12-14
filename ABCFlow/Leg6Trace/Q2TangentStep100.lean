/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState101
import ABCFlow.Leg6Data.Q2TangentState100
import ABCFlow.Leg6Trace.Q2Step100

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step100 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step100
  inputBox := box100
  outputBox := box101
  tubeBox := ![![⟨(-29043695201693 : ℚ) / 576460752303423488, (-50042257310075 : ℚ) / 1152921504606846976⟩, ⟨(-33776863470685 : ℚ) / 1152921504606846976, (-26462622711347 : ℚ) / 1152921504606846976⟩, ⟨(-47760560177693 : ℚ) / 576460752303423488, (-91839359357157 : ℚ) / 1152921504606846976⟩], ![⟨(11791872104847 : ℚ) / 72057594037927936, (28063058360515 : ℚ) / 144115188075855872⟩, ⟨(-1085666009000233 : ℚ) / 1152921504606846976, (-1080174601962597 : ℚ) / 1152921504606846976⟩, ⟨(-817483961597675 : ℚ) / 1152921504606846976, (-383504303439931 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step100_accepted : step100.check = true := by
  apply step100.check_of_parts ABCFlow.Leg6Trace.Q2.step100_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2

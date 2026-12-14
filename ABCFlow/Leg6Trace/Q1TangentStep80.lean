/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState81
import ABCFlow.Leg6Data.Q1TangentState80
import ABCFlow.Leg6Trace.Q1Step80

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step80 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step80
  inputBox := box80
  outputBox := box81
  tubeBox := ![![⟨(-3109147256589 : ℚ) / 144115188075855872, (-21301467568075 : ℚ) / 1152921504606846976⟩, ⟨(-61562417479643 : ℚ) / 1152921504606846976, (-59675168024933 : ℚ) / 1152921504606846976⟩, ⟨(-32210818019561 : ℚ) / 1152921504606846976, (-12893057887277 : ℚ) / 576460752303423488⟩], ![⟨(-165336136426299 : ℚ) / 1152921504606846976, (-128715587330827 : ℚ) / 1152921504606846976⟩, ⟨(-416207035636609 : ℚ) / 576460752303423488, (-826837031509687 : ℚ) / 1152921504606846976⟩, ⟨(-508692134422305 : ℚ) / 1152921504606846976, (-434522375559023 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step80_accepted : step80.check = true := by
  apply step80.check_of_parts ABCFlow.Leg6Trace.Q1.step80_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

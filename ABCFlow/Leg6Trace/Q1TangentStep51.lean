/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState52
import ABCFlow.Leg6Data.Q1TangentState51
import ABCFlow.Leg6Trace.Q1Step51

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step51 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step51
  inputBox := box51
  outputBox := box52
  tubeBox := ![![⟨(-4195702997379 : ℚ) / 576460752303423488, (-2098390101129 : ℚ) / 576460752303423488⟩, ⟨(-18852236428041 : ℚ) / 576460752303423488, (-16887028092687 : ℚ) / 576460752303423488⟩, ⟨(26120049636503 : ℚ) / 1152921504606846976, (1856781090187 : ℚ) / 72057594037927936⟩], ![⟨(25769053028901 : ℚ) / 1152921504606846976, (32225787475543 : ℚ) / 576460752303423488⟩, ⟨(-262445141327285 : ℚ) / 1152921504606846976, (-204917626398701 : ℚ) / 1152921504606846976⟩, ⟨(500504532284057 : ℚ) / 1152921504606846976, (516758560637709 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step51_accepted : step51.check = true := by
  apply step51.check_of_parts ABCFlow.Leg6Trace.Q1.step51_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

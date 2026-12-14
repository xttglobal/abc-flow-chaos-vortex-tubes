/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState59
import ABCFlow.Leg6Data.Q1TangentState58
import ABCFlow.Leg6Trace.Q1Step58

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step58 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step58
  inputBox := box58
  outputBox := box59
  tubeBox := ![![⟨(-3939153342467 : ℚ) / 72057594037927936, (-51855525357719 : ℚ) / 1152921504606846976⟩, ⟨(-5891575845359 : ℚ) / 72057594037927936, (-82562870146903 : ℚ) / 1152921504606846976⟩, ⟨(66544751998181 : ℚ) / 1152921504606846976, (37871255232197 : ℚ) / 576460752303423488⟩], ![⟨(-494944601459933 : ℚ) / 1152921504606846976, (-96696558595277 : ℚ) / 288230376151711744⟩, ⟨(-904815007751909 : ℚ) / 1152921504606846976, (-389705147970753 : ℚ) / 576460752303423488⟩, ⟨(782641021244719 : ℚ) / 1152921504606846976, (859000679596543 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step58_accepted : step58.check = true := by
  apply step58.check_of_parts ABCFlow.Leg6Trace.Q1.step58_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

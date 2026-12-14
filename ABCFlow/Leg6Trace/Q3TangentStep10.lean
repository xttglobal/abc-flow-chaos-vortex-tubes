/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState11
import ABCFlow.Leg6Data.Q3TangentState10
import ABCFlow.Leg6Trace.Q3Step10

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step10 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step10
  inputBox := box10
  outputBox := box11
  tubeBox := ![![⟨(-15684483990205 : ℚ) / 1152921504606846976, (-3786101139037 : ℚ) / 288230376151711744⟩, ⟨(-3378075003951 : ℚ) / 288230376151711744, (-6198024322209 : ℚ) / 576460752303423488⟩, ⟨(1349579026787 : ℚ) / 1152921504606846976, (1445499503473 : ℚ) / 1152921504606846976⟩], ![⟨(-53549853678119 : ℚ) / 1152921504606846976, (-44581984213637 : ℚ) / 1152921504606846976⟩, ⟨(8703621440635 : ℚ) / 72057594037927936, (150394810535269 : ℚ) / 1152921504606846976⟩, ⟨(151710850938555 : ℚ) / 1152921504606846976, (173861854211595 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step10_accepted : step10.check = true := by
  apply step10.check_of_parts ABCFlow.Leg6Trace.Q3.step10_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

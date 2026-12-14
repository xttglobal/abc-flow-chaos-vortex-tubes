/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState165
import ABCFlow.Leg6Data.Q1TangentState164
import ABCFlow.Leg6Trace.Q1Step164

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step164 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step164
  inputBox := box164
  outputBox := box165
  tubeBox := ![![⟨(179547625415685 : ℚ) / 1152921504606846976, (229575278886671 : ℚ) / 1152921504606846976⟩, ⟨(1087845417791033 : ℚ) / 1152921504606846976, (627496653656237 : ℚ) / 576460752303423488⟩, ⟨(294798145482527 : ℚ) / 288230376151711744, (1353026914125635 : ℚ) / 1152921504606846976⟩], ![⟨(-362933694998363 : ℚ) / 1152921504606846976, (-212388754948345 : ℚ) / 1152921504606846976⟩, ⟨(-1599150349699137 : ℚ) / 576460752303423488, (-2741673638141825 : ℚ) / 1152921504606846976⟩, ⟨(-1605639127857633 : ℚ) / 576460752303423488, (-2745176823519221 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step164_accepted : step164.check = true := by
  apply step164.check_of_parts ABCFlow.Leg6Trace.Q1.step164_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

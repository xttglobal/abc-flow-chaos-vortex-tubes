/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState117
import ABCFlow.Leg6Data.Q1TangentState116
import ABCFlow.Leg6Trace.Q1Step116

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step116 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step116
  inputBox := box116
  outputBox := box117
  tubeBox := ![![⟨(-163932772393283 : ℚ) / 288230376151711744, (-570695513042821 : ℚ) / 1152921504606846976⟩, ⟨(27465477341705 : ℚ) / 72057594037927936, (521184856280149 : ℚ) / 1152921504606846976⟩, ⟨(-506692940361383 : ℚ) / 1152921504606846976, (-442869470314497 : ℚ) / 1152921504606846976⟩], ![⟨(1246990564423223 : ℚ) / 576460752303423488, (2887487511204431 : ℚ) / 1152921504606846976⟩, ⟨(-3069303083298011 : ℚ) / 1152921504606846976, (-2702528316839711 : ℚ) / 1152921504606846976⟩, ⟨(1675651459316305 : ℚ) / 1152921504606846976, (2052813852156763 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step116_accepted : step116.check = true := by
  apply step116.check_of_parts ABCFlow.Leg6Trace.Q1.step116_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

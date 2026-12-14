/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState33
import ABCFlow.Leg6Data.Q0TangentState32
import ABCFlow.Leg6Trace.Q0Step32

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step32 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step32
  inputBox := box32
  outputBox := box33
  tubeBox := ![![⟨(2220760478663 : ℚ) / 288230376151711744, (11398210917925 : ℚ) / 1152921504606846976⟩, ⟨(-20643467472225 : ℚ) / 576460752303423488, (-19792078126177 : ℚ) / 576460752303423488⟩, ⟨(-17363364486919 : ℚ) / 1152921504606846976, (-15095751048263 : ℚ) / 1152921504606846976⟩], ![⟨(-51502437029171 : ℚ) / 288230376151711744, (-158838672850247 : ℚ) / 1152921504606846976⟩, ⟨(507279552110729 : ℚ) / 576460752303423488, (1086903325037209 : ℚ) / 1152921504606846976⟩, ⟨(1248707103052467 : ℚ) / 1152921504606846976, (1315372944776243 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step32_accepted : step32.check = true := by
  apply step32.check_of_parts ABCFlow.Leg6Trace.Q0.step32_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

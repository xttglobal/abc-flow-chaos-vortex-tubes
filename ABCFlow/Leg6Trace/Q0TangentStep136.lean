/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState137
import ABCFlow.Leg6Data.Q0TangentState136
import ABCFlow.Leg6Trace.Q0Step136

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step136 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step136
  inputBox := box136
  outputBox := box137
  tubeBox := ![![⟨(-323813347641151 : ℚ) / 1152921504606846976, (-290933093331447 : ℚ) / 1152921504606846976⟩, ⟨(323785717451477 : ℚ) / 1152921504606846976, (170908104425253 : ℚ) / 576460752303423488⟩, ⟨(137238994624807 : ℚ) / 1152921504606846976, (195893394362971 : ℚ) / 1152921504606846976⟩], ![⟨(198198111052199 : ℚ) / 288230376151711744, (241410558757097 : ℚ) / 288230376151711744⟩, ⟨(-1446055144086647 : ℚ) / 1152921504606846976, (-648955799654159 : ℚ) / 576460752303423488⟩, ⟨(23568092276355 : ℚ) / 1152921504606846976, (243166065841389 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step136_accepted : step136.check = true := by
  apply step136.check_of_parts ABCFlow.Leg6Trace.Q0.step136_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

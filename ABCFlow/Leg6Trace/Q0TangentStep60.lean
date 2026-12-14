/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState61
import ABCFlow.Leg6Data.Q0TangentState60
import ABCFlow.Leg6Trace.Q0Step60

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step60 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step60
  inputBox := box60
  outputBox := box61
  tubeBox := ![![⟨(-87639099241469 : ℚ) / 1152921504606846976, (-74848659567591 : ℚ) / 1152921504606846976⟩, ⟨(-59806014164247 : ℚ) / 576460752303423488, (-53250706157075 : ℚ) / 576460752303423488⟩, ⟨(42551072436187 : ℚ) / 576460752303423488, (47504127863595 : ℚ) / 576460752303423488⟩], ![⟨(-365157192447151 : ℚ) / 576460752303423488, (-303077355457857 : ℚ) / 576460752303423488⟩, ⟨(-1170161972629469 : ℚ) / 1152921504606846976, (-1031506714786279 : ℚ) / 1152921504606846976⟩, ⟨(933521924428823 : ℚ) / 1152921504606846976, (508063831426797 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step60_accepted : step60.check = true := by
  apply step60.check_of_parts ABCFlow.Leg6Trace.Q0.step60_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

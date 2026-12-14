/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState10
import ABCFlow.Leg6Data.Q1TangentState9
import ABCFlow.Leg6Trace.Q1Step9

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step9 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step9
  inputBox := box9
  outputBox := box10
  tubeBox := ![![⟨(-7575675607979 : ℚ) / 576460752303423488, (-14623552100223 : ℚ) / 1152921504606846976⟩, ⟨(-12400328469399 : ℚ) / 1152921504606846976, (-11277659206957 : ℚ) / 1152921504606846976⟩, ⟨(1445271240695 : ℚ) / 1152921504606846976, (372549015897 : ℚ) / 288230376151711744⟩], ![⟨(-44579054822985 : ℚ) / 1152921504606846976, (-18272841853479 : ℚ) / 576460752303423488⟩, ⟨(130105089915545 : ℚ) / 1152921504606846976, (69629043438355 : ℚ) / 576460752303423488⟩, ⟨(131728717069555 : ℚ) / 1152921504606846976, (2370460629701 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step9_accepted : step9.check = true := by
  apply step9.check_of_parts ABCFlow.Leg6Trace.Q1.step9_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

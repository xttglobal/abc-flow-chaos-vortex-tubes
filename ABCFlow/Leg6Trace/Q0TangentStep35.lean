/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState36
import ABCFlow.Leg6Data.Q0TangentState35
import ABCFlow.Leg6Trace.Q0Step35

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step35 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step35
  inputBox := box35
  outputBox := box36
  tubeBox := ![![⟨(14139812115561 : ℚ) / 1152921504606846976, (15505429969965 : ℚ) / 1152921504606846976⟩, ⟨(-17680251329885 : ℚ) / 576460752303423488, (-16501806404387 : ℚ) / 576460752303423488⟩, ⟨(-4866760509901 : ℚ) / 576460752303423488, (-1703361790219 : ℚ) / 288230376151711744⟩], ![⟨(-61988894013095 : ℚ) / 1152921504606846976, (-11303307501901 : ℚ) / 1152921504606846976⟩, ⟨(363440088301203 : ℚ) / 576460752303423488, (207785257972611 : ℚ) / 288230376151711744⟩, ⟨(996952582700593 : ℚ) / 1152921504606846976, (543183327463713 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step35_accepted : step35.check = true := by
  apply step35.check_of_parts ABCFlow.Leg6Trace.Q0.step35_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState33
import ABCFlow.Leg6Data.Q2TangentState32
import ABCFlow.Leg6Trace.Q2Step32

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step32 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step32
  inputBox := box32
  outputBox := box33
  tubeBox := ![![⟨(8890277556839 : ℚ) / 1152921504606846976, (5701649598067 : ℚ) / 576460752303423488⟩, ⟨(-10318386141801 : ℚ) / 288230376151711744, (-39568285865867 : ℚ) / 1152921504606846976⟩, ⟨(-17353482077157 : ℚ) / 1152921504606846976, (-15083536508307 : ℚ) / 1152921504606846976⟩], ![⟨(-205549080034253 : ℚ) / 1152921504606846976, (-79195830505833 : ℚ) / 576460752303423488⟩, ⟨(253372697931679 : ℚ) / 288230376151711744, (542959764639909 : ℚ) / 576460752303423488⟩, ⟨(1247581421526467 : ℚ) / 1152921504606846976, (1314306821633951 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step32_accepted : step32.check = true := by
  apply step32.check_of_parts ABCFlow.Leg6Trace.Q2.step32_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState185
import ABCFlow.Leg6Data.Q3TangentState184
import ABCFlow.Leg6Trace.Q3Step184

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step184 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step184
  inputBox := box184
  outputBox := box185
  tubeBox := ![![⟨(-586878763345131 : ℚ) / 1152921504606846976, (-29665897563889 : ℚ) / 72057594037927936⟩, ⟨(-371516739151589 : ℚ) / 1152921504606846976, (-129135491516775 : ℚ) / 576460752303423488⟩, ⟨(2292228974317 : ℚ) / 4503599627370496, (698152346917427 : ℚ) / 1152921504606846976⟩], ![⟨(380628710670915 : ℚ) / 288230376151711744, (486318012160171 : ℚ) / 288230376151711744⟩, ⟨(57357860452515 : ℚ) / 72057594037927936, (666469988792045 : ℚ) / 576460752303423488⟩, ⟨(-554540280227719 : ℚ) / 288230376151711744, (-1765073266504705 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step184_accepted : step184.check = true := by
  apply step184.check_of_parts ABCFlow.Leg6Trace.Q3.step184_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState164
import ABCFlow.Leg6Data.Q0TangentState163
import ABCFlow.Leg6Trace.Q0Step163

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step163 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step163
  inputBox := box163
  outputBox := box164
  tubeBox := ![![⟨(222739918297655 : ℚ) / 1152921504606846976, (273018935489085 : ℚ) / 1152921504606846976⟩, ⟨(1229126208010429 : ℚ) / 1152921504606846976, (700781212599927 : ℚ) / 576460752303423488⟩, ⟨(1327837109331925 : ℚ) / 1152921504606846976, (376125323589027 : ℚ) / 288230376151711744⟩], ![⟨(-479179557515281 : ℚ) / 1152921504606846976, (-327404947510431 : ℚ) / 1152921504606846976⟩, ⟨(-3548915860244977 : ℚ) / 1152921504606846976, (-3076828269272959 : ℚ) / 1152921504606846976⟩, ⟨(-3564245864521729 : ℚ) / 1152921504606846976, (-3087173796112395 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step163_accepted : step163.check = true := by
  apply step163.check_of_parts ABCFlow.Leg6Trace.Q0.step163_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState117
import ABCFlow.Leg4Data.Q1TangentState116
import ABCFlow.Leg4Trace.Q1Step116

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step116 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step116
  inputBox := box116
  outputBox := box117
  tubeBox := ![![⟨(23170381055255 : ℚ) / 288230376151711744, (28524726438273 : ℚ) / 288230376151711744⟩, ⟨(-156902993740417 : ℚ) / 1152921504606846976, (-58069975457963 : ℚ) / 576460752303423488⟩, ⟨(-149995519973459 : ℚ) / 576460752303423488, (-284173840853921 : ℚ) / 1152921504606846976⟩], ![⟨(417159090477477 : ℚ) / 1152921504606846976, (505481001675709 : ℚ) / 1152921504606846976⟩, ⟨(-127624864938183 : ℚ) / 288230376151711744, (-347732070903135 : ℚ) / 1152921504606846976⟩, ⟨(-541017033409009 : ℚ) / 576460752303423488, (-1028764290646025 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step116_accepted : step116.check = true := by
  apply step116.check_of_parts ABCFlow.Leg4Trace.Q1.step116_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1

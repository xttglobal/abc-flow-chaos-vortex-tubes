/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState133
import ABCFlow.Leg6Data.Q1TangentState132
import ABCFlow.Leg6Trace.Q1Step132

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step132 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step132
  inputBox := box132
  outputBox := box133
  tubeBox := ![![⟨(-485017152970823 : ℚ) / 1152921504606846976, (-211974454412213 : ℚ) / 576460752303423488⟩, ⟨(201720302931375 : ℚ) / 576460752303423488, (457882579599803 : ℚ) / 1152921504606846976⟩, ⟨(-29462092556817 : ℚ) / 288230376151711744, (-39019843445329 : ℚ) / 1152921504606846976⟩], ![⟨(1469249876725727 : ℚ) / 1152921504606846976, (1782652843359799 : ℚ) / 1152921504606846976⟩, ⟨(-2203623970239657 : ℚ) / 1152921504606846976, (-1891104233185377 : ℚ) / 1152921504606846976⟩, ⟨(448042850736289 : ℚ) / 576460752303423488, (304712131910499 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step132_accepted : step132.check = true := by
  apply step132.check_of_parts ABCFlow.Leg6Trace.Q1.step132_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

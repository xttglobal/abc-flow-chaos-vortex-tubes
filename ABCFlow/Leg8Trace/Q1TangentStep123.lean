/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState124
import ABCFlow.Leg8Data.Q1TangentState123
import ABCFlow.Leg8Trace.Q1Step123

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step123 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step123
  inputBox := box123
  outputBox := box124
  tubeBox := ![![⟨(376392816625919 : ℚ) / 1152921504606846976, (27968950661645 : ℚ) / 72057594037927936⟩, ⟨(113218321866051 : ℚ) / 576460752303423488, (301354624683731 : ℚ) / 1152921504606846976⟩, ⟨(-536380571549895 : ℚ) / 1152921504606846976, (-466314646767609 : ℚ) / 1152921504606846976⟩], ![⟨(772938571156521 : ℚ) / 576460752303423488, (929605701996663 : ℚ) / 576460752303423488⟩, ⟨(257469649958245 : ℚ) / 288230376151711744, (338420583378737 : ℚ) / 288230376151711744⟩, ⟨(-2207958205125509 : ℚ) / 1152921504606846976, (-1880198187397739 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step123_accepted : step123.check = true := by
  apply step123.check_of_parts ABCFlow.Leg8Trace.Q1.step123_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1

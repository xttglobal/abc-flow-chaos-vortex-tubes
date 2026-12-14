/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState124
import ABCFlow.Leg6Data.Q1TangentState123
import ABCFlow.Leg6Trace.Q1Step123

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step123 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step123
  inputBox := box123
  outputBox := box124
  tubeBox := ![![⟨(-255569045061541 : ℚ) / 288230376151711744, (-1002044982607225 : ℚ) / 1152921504606846976⟩, ⟨(224936124410949 : ℚ) / 288230376151711744, (465105174134545 : ℚ) / 576460752303423488⟩, ⟨(-761061774872915 : ℚ) / 1152921504606846976, (-182863228860147 : ℚ) / 288230376151711744⟩], ![⟨(4362138471724019 : ℚ) / 1152921504606846976, (2248599381215405 : ℚ) / 576460752303423488⟩, ⟨(-4799163035883235 : ℚ) / 1152921504606846976, (-4672717322961511 : ℚ) / 1152921504606846976⟩, ⟨(1811462947488853 : ℚ) / 576460752303423488, (1869758353830703 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step123_accepted : step123.check = true := by
  apply step123.check_of_parts ABCFlow.Leg6Trace.Q1.step123_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

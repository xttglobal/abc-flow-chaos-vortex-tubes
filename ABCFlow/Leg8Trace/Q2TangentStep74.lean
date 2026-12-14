/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState75
import ABCFlow.Leg8Data.Q2TangentState74
import ABCFlow.Leg8Trace.Q2Step74

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step74 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step74
  inputBox := box74
  outputBox := box75
  tubeBox := ![![⟨(13860352905485 : ℚ) / 72057594037927936, (250101096250385 : ℚ) / 1152921504606846976⟩, ⟨(-257956999975897 : ℚ) / 1152921504606846976, (-235958379410773 : ℚ) / 1152921504606846976⟩, ⟨(-8400625504605 : ℚ) / 144115188075855872, (-23404442290329 : ℚ) / 1152921504606846976⟩], ![⟨(220688936220561 : ℚ) / 288230376151711744, (1046216460346715 : ℚ) / 1152921504606846976⟩, ⟨(-665981587364077 : ℚ) / 576460752303423488, (-294964365498681 : ℚ) / 288230376151711744⟩, ⟨(16883160292497 : ℚ) / 144115188075855872, (84889888682917 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step74_accepted : step74.check = true := by
  apply step74.check_of_parts ABCFlow.Leg8Trace.Q2.step74_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2

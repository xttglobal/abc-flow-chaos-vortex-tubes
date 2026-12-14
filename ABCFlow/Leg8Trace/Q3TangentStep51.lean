/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState52
import ABCFlow.Leg8Data.Q3TangentState51
import ABCFlow.Leg8Trace.Q3Step51

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step51 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step51
  inputBox := box51
  outputBox := box52
  tubeBox := ![![⟨(112356842430291 : ℚ) / 576460752303423488, (262753342788325 : ℚ) / 1152921504606846976⟩, ⟨(-103061765520263 : ℚ) / 576460752303423488, (-172595170582825 : ℚ) / 1152921504606846976⟩, ⟨(82329474829869 : ℚ) / 576460752303423488, (194382443554933 : ℚ) / 1152921504606846976⟩], ![⟨(71123448952909 : ℚ) / 72057594037927936, (1339780539355071 : ℚ) / 1152921504606846976⟩, ⟨(-383920687858999 : ℚ) / 288230376151711744, (-1372352815715749 : ℚ) / 1152921504606846976⟩, ⟨(513595530191073 : ℚ) / 1152921504606846976, (355260323768859 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step51_accepted : step51.check = true := by
  apply step51.check_of_parts ABCFlow.Leg8Trace.Q3.step51_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3

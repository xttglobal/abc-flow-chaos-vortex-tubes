/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState116
import ABCFlow.Leg3Data.Q2TangentState115
import ABCFlow.Leg3Trace.Q2Step115

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step115 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step115
  inputBox := box115
  outputBox := box116
  tubeBox := ![![⟨(87324786115491 : ℚ) / 1152921504606846976, (106196965114813 : ℚ) / 1152921504606846976⟩, ⟨(-58876799791439 : ℚ) / 576460752303423488, (-20988457870871 : ℚ) / 288230376151711744⟩, ⟨(-249413535316625 : ℚ) / 1152921504606846976, (-238919419574625 : ℚ) / 1152921504606846976⟩], ![⟨(235714504374319 : ℚ) / 576460752303423488, (563450242152877 : ℚ) / 1152921504606846976⟩, ⟨(-437200332701661 : ℚ) / 1152921504606846976, (-274840683074801 : ℚ) / 1152921504606846976⟩, ⟨(-67369735561907 : ℚ) / 72057594037927936, (-520819876999551 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step115_accepted : step115.check = true := by
  apply step115.check_of_parts ABCFlow.Leg3Trace.Q2.step115_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2

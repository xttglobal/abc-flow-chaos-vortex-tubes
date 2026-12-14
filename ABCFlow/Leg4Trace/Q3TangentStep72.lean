/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState73
import ABCFlow.Leg4Data.Q3TangentState72
import ABCFlow.Leg4Trace.Q3Step72

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step72 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step72
  inputBox := box72
  outputBox := box73
  tubeBox := ![![⟨(279140003965605 : ℚ) / 1152921504606846976, (321727018175337 : ℚ) / 1152921504606846976⟩, ⟨(-158532052789387 : ℚ) / 576460752303423488, (-277096100206529 : ℚ) / 1152921504606846976⟩, ⟨(17985343405669 : ℚ) / 288230376151711744, (31110542648207 : ℚ) / 288230376151711744⟩], ![⟨(659105537128173 : ℚ) / 576460752303423488, (786874349426575 : ℚ) / 576460752303423488⟩, ⟨(-1819422161132299 : ℚ) / 1152921504606846976, (-1561474931308527 : ℚ) / 1152921504606846976⟩, ⟨(777801593683041 : ℚ) / 1152921504606846976, (1051486219990041 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step72_accepted : step72.check = true := by
  apply step72.check_of_parts ABCFlow.Leg4Trace.Q3.step72_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3

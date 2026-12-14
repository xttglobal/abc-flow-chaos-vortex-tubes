/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState82
import ABCFlow.Leg3Data.Q3TangentState81
import ABCFlow.Leg3Trace.Q3Step81

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step81 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step81
  inputBox := box81
  outputBox := box82
  tubeBox := ![![⟨(50072302155039 : ℚ) / 576460752303423488, (55599263653841 : ℚ) / 576460752303423488⟩, ⟨(-236349327999939 : ℚ) / 1152921504606846976, (-216591811119085 : ℚ) / 1152921504606846976⟩, ⟨(-130323523660105 : ℚ) / 576460752303423488, (-228715903544161 : ℚ) / 1152921504606846976⟩], ![⟨(354982323192685 : ℚ) / 1152921504606846976, (419191433250045 : ℚ) / 1152921504606846976⟩, ⟨(-69704240252377 : ℚ) / 72057594037927936, (-262224017209899 : ℚ) / 288230376151711744⟩, ⟨(-875352730961233 : ℚ) / 1152921504606846976, (-181517234347985 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step81_accepted : step81.check = true := by
  apply step81.check_of_parts ABCFlow.Leg3Trace.Q3.step81_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState35
import ABCFlow.M0QuadraticData.TangentState34
import ABCFlow.M0QuadraticTrace.Step34

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step34 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step34
  inputBox := box34
  outputBox := box35
  tubeBox := ![![⟨(-15589819341091 : ℚ) / 1152921504606846976, (-13473377769371 : ℚ) / 1152921504606846976⟩, ⟨(349056376073 : ℚ) / 72057594037927936, (430185016497 : ℚ) / 72057594037927936⟩, ⟨(-11245016785807 : ℚ) / 1152921504606846976, (-2464666776599 : ℚ) / 288230376151711744⟩], ![⟨(41608767445145 : ℚ) / 576460752303423488, (93840307610235 : ℚ) / 1152921504606846976⟩, ⟨(350633900766985 : ℚ) / 576460752303423488, (357825799626329 : ℚ) / 576460752303423488⟩, ⟨(779307497291745 : ℚ) / 1152921504606846976, (787793162414891 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step34_accepted : step34.check = true := by
  apply step34.check_of_parts M0QuadraticTrace.step34_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace

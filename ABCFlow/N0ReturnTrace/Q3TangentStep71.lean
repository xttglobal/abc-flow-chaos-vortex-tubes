/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState72
import ABCFlow.N0ReturnData.Q3TangentState71
import ABCFlow.N0ReturnTrace.Q3Step71

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step71 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step71
  inputBox := box71
  outputBox := box72
  tubeBox := ![![⟨(69879122691615 : ℚ) / 288230376151711744, (320997848366929 : ℚ) / 1152921504606846976⟩, ⟨(-314173109939137 : ℚ) / 1152921504606846976, (-68902223480563 : ℚ) / 288230376151711744⟩, ⟨(52965485353691 : ℚ) / 1152921504606846976, (52529651018547 : ℚ) / 576460752303423488⟩], ![⟨(1318063504745107 : ℚ) / 1152921504606846976, (1570150762297197 : ℚ) / 1152921504606846976⟩, ⟨(-1832443842063845 : ℚ) / 1152921504606846976, (-789565128058497 : ℚ) / 576460752303423488⟩, ⟨(176752806781751 : ℚ) / 288230376151711744, (979950065130643 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step71_accepted : step71.check = true := by
  apply step71.check_of_parts ABCFlow.N0ReturnTrace.Q3.step71_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

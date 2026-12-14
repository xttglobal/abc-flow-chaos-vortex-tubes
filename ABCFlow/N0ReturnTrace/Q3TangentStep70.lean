/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState71
import ABCFlow.N0ReturnData.Q3TangentState70
import ABCFlow.N0ReturnTrace.Q3Step70

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step70 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step70
  inputBox := box70
  outputBox := box71
  tubeBox := ![![⟨(613361088651 : ℚ) / 2251799813685248, (90319593296211 : ℚ) / 288230376151711744⟩, ⟨(-21961366941361 : ℚ) / 72057594037927936, (-38332170414915 : ℚ) / 144115188075855872⟩, ⟨(99719006055743 : ℚ) / 1152921504606846976, (39016545082843 : ℚ) / 288230376151711744⟩], ![⟨(381329033850523 : ℚ) / 288230376151711744, (113221968662739 : ℚ) / 72057594037927936⟩, ⟨(-2074251527760245 : ℚ) / 1152921504606846976, (-1785168166469037 : ℚ) / 1152921504606846976⟩, ⟨(59204188778789 : ℚ) / 72057594037927936, (1245612758428531 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step70_accepted : step70.check = true := by
  apply step70.check_of_parts ABCFlow.N0ReturnTrace.Q3.step70_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

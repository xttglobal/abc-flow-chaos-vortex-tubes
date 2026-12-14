/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState95
import ABCFlow.N0ReturnData.Q1TangentState94
import ABCFlow.N0ReturnTrace.Q1Step94

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step94 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step94
  inputBox := box94
  outputBox := box95
  tubeBox := ![![⟨(-27931815382047 : ℚ) / 144115188075855872, (-190086343990215 : ℚ) / 1152921504606846976⟩, ⟨(-290471101738141 : ℚ) / 288230376151711744, (-267833376768135 : ℚ) / 288230376151711744⟩, ⟨(-598824572126145 : ℚ) / 576460752303423488, (-1106319401082739 : ℚ) / 1152921504606846976⟩], ![⟨(-791867428131407 : ℚ) / 1152921504606846976, (-171020118106709 : ℚ) / 288230376151711744⟩, ⟨(-4192746867067867 : ℚ) / 1152921504606846976, (-3852451389457583 : ℚ) / 1152921504606846976⟩, ⟨(-4176137118696917 : ℚ) / 1152921504606846976, (-3824284170889581 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step94_accepted : step94.check = true := by
  apply step94.check_of_parts ABCFlow.N0ReturnTrace.Q1.step94_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1

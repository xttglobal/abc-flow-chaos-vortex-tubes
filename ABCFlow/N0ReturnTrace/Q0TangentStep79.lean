/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState80
import ABCFlow.N0ReturnData.Q0TangentState79
import ABCFlow.N0ReturnTrace.Q0Step79

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step79 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step79
  inputBox := box79
  outputBox := box80
  tubeBox := ![![⟨(134800669397341 : ℚ) / 1152921504606846976, (147796455195659 : ℚ) / 1152921504606846976⟩, ⟨(-231813544601825 : ℚ) / 1152921504606846976, (-13699670314877 : ℚ) / 72057594037927936⟩, ⟨(-57812214692705 : ℚ) / 288230376151711744, (-197817715003255 : ℚ) / 1152921504606846976⟩], ![⟨(453646527981551 : ℚ) / 1152921504606846976, (528763175586657 : ℚ) / 1152921504606846976⟩, ⟨(-1019041168975083 : ℚ) / 1152921504606846976, (-995493966904327 : ℚ) / 1152921504606846976⟩, ⟨(-76239565241625 : ℚ) / 144115188075855872, (-465852799699771 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step79_accepted : step79.check = true := by
  apply step79.check_of_parts ABCFlow.N0ReturnTrace.Q0.step79_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0

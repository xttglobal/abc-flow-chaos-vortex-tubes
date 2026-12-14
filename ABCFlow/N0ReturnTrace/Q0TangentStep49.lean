/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState50
import ABCFlow.N0ReturnData.Q0TangentState49
import ABCFlow.N0ReturnTrace.Q0Step49

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step49 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step49
  inputBox := box49
  outputBox := box50
  tubeBox := ![![⟨(155283289763941 : ℚ) / 1152921504606846976, (45499760514789 : ℚ) / 288230376151711744⟩, ⟨(-137154440749825 : ℚ) / 1152921504606846976, (-114394583066381 : ℚ) / 1152921504606846976⟩, ⟨(111761543574385 : ℚ) / 1152921504606846976, (132288832847607 : ℚ) / 1152921504606846976⟩], ![⟨(205322333531555 : ℚ) / 288230376151711744, (970341247234815 : ℚ) / 1152921504606846976⟩, ⟨(-1238381657493693 : ℚ) / 1152921504606846976, (-1128973098513379 : ℚ) / 1152921504606846976⟩, ⟨(203266741112125 : ℚ) / 1152921504606846976, (354240162394083 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step49_accepted : step49.check = true := by
  apply step49.check_of_parts ABCFlow.N0ReturnTrace.Q0.step49_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0

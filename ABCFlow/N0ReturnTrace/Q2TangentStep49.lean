/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState50
import ABCFlow.N0ReturnData.Q2TangentState49
import ABCFlow.N0ReturnTrace.Q2Step49

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step49 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step49
  inputBox := box49
  outputBox := box50
  tubeBox := ![![⟨(38782269712583 : ℚ) / 288230376151711744, (181820669376585 : ℚ) / 1152921504606846976⟩, ⟨(-136971375688561 : ℚ) / 1152921504606846976, (-114239251983111 : ℚ) / 1152921504606846976⟩, ⟨(55814268134657 : ℚ) / 576460752303423488, (132133877779729 : ℚ) / 1152921504606846976⟩], ![⟨(824698576761227 : ℚ) / 1152921504606846976, (243585668464315 : ℚ) / 288230376151711744⟩, ⟨(-1242106708086763 : ℚ) / 1152921504606846976, (-1132284050886623 : ℚ) / 1152921504606846976⟩, ⟨(204397448849437 : ℚ) / 1152921504606846976, (355834718280999 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step49_accepted : step49.check = true := by
  apply step49.check_of_parts ABCFlow.N0ReturnTrace.Q2.step49_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

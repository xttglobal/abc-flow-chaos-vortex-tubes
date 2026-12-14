/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState52
import ABCFlow.N0ReturnData.Q2TangentState51
import ABCFlow.N0ReturnTrace.Q2Step51

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step51 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step51
  inputBox := box51
  outputBox := box52
  tubeBox := ![![⟨(212630920085915 : ℚ) / 1152921504606846976, (124282458479905 : ℚ) / 576460752303423488⟩, ⟨(-97708584745625 : ℚ) / 576460752303423488, (-40919810304883 : ℚ) / 288230376151711744⟩, ⟨(155998614897529 : ℚ) / 1152921504606846976, (184100214739057 : ℚ) / 1152921504606846976⟩], ![⟨(1143020584135055 : ℚ) / 1152921504606846976, (672652595479381 : ℚ) / 576460752303423488⟩, ⟨(-1536545388523223 : ℚ) / 1152921504606846976, (-1372103985304827 : ℚ) / 1152921504606846976⟩, ⟨(32861024886801 : ℚ) / 72057594037927936, (361504767485657 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step51_accepted : step51.check = true := by
  apply step51.check_of_parts ABCFlow.N0ReturnTrace.Q2.step51_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

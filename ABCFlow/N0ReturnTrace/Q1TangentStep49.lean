/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState50
import ABCFlow.N0ReturnData.Q1TangentState49
import ABCFlow.N0ReturnTrace.Q1Step49

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step49 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step49
  inputBox := box49
  outputBox := box50
  tubeBox := ![![⟨(1212548390987 : ℚ) / 9007199254740992, (181909868029171 : ℚ) / 1152921504606846976⟩, ⟨(-34265730495557 : ℚ) / 288230376151711744, (-114316927696515 : ℚ) / 1152921504606846976⟩, ⟨(55847519016603 : ℚ) / 576460752303423488, (66105676868557 : ℚ) / 576460752303423488⟩], ![⟨(822994447054425 : ℚ) / 1152921504606846976, (486171269063409 : ℚ) / 576460752303423488⟩, ⟨(-1240244653012351 : ℚ) / 1152921504606846976, (-565314442841925 : ℚ) / 576460752303423488⟩, ⟨(25479146325951 : ℚ) / 144115188075855872, (2773739158393 : ℚ) / 9007199254740992⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step49_accepted : step49.check = true := by
  apply step49.check_of_parts ABCFlow.N0ReturnTrace.Q1.step49_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1

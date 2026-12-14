/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState85
import ABCFlow.N0ReturnData.Q2TangentState84
import ABCFlow.N0ReturnTrace.Q2Step84

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step84 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step84
  inputBox := box84
  outputBox := box85
  tubeBox := ![![⟨(33664462605841 : ℚ) / 576460752303423488, (84737772315851 : ℚ) / 1152921504606846976⟩, ⟨(-189382537556065 : ℚ) / 576460752303423488, (-335618202253853 : ℚ) / 1152921504606846976⟩, ⟨(-429174770594727 : ℚ) / 1152921504606846976, (-190919467762865 : ℚ) / 576460752303423488⟩], ![⟨(165229000274449 : ℚ) / 1152921504606846976, (58707490325437 : ℚ) / 288230376151711744⟩, ⟨(-1470534102178251 : ℚ) / 1152921504606846976, (-165041974785173 : ℚ) / 144115188075855872⟩, ⟨(-693907957442869 : ℚ) / 576460752303423488, (-600605193386485 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step84_accepted : step84.check = true := by
  apply step84.check_of_parts ABCFlow.N0ReturnTrace.Q2.step84_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

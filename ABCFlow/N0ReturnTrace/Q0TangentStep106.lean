/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState107
import ABCFlow.N0ReturnData.Q0TangentState106
import ABCFlow.N0ReturnTrace.Q0Step106

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step106 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step106
  inputBox := box106
  outputBox := box107
  tubeBox := ![![⟨(-33736756435219 : ℚ) / 576460752303423488, (-40252266661577 : ℚ) / 1152921504606846976⟩, ⟨(-67957960402383 : ℚ) / 144115188075855872, (-116563958373907 : ℚ) / 288230376151711744⟩, ⟨(-599829166669467 : ℚ) / 1152921504606846976, (-519676339247981 : ℚ) / 1152921504606846976⟩], ![⟨(-63994620627189 : ℚ) / 576460752303423488, (-3351646552715 : ℚ) / 144115188075855872⟩, ⟨(-983874828204915 : ℚ) / 576460752303423488, (-1678472721446461 : ℚ) / 1152921504606846976⟩, ⟨(-2099406196618569 : ℚ) / 1152921504606846976, (-226274664332265 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step106_accepted : step106.check = true := by
  apply step106.check_of_parts ABCFlow.N0ReturnTrace.Q0.step106_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0

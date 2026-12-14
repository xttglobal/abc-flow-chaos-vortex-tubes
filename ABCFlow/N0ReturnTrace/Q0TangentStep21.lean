/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState22
import ABCFlow.N0ReturnData.Q0TangentState21
import ABCFlow.N0ReturnTrace.Q0Step21

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step21 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step21
  inputBox := box21
  outputBox := box22
  tubeBox := ![![⟨(709998863157 : ℚ) / 288230376151711744, (3217887312003 : ℚ) / 1152921504606846976⟩, ⟨(-188221449089 : ℚ) / 576460752303423488, (-168241551947 : ℚ) / 576460752303423488⟩, ⟨(2923325533087 : ℚ) / 1152921504606846976, (1607121746465 : ℚ) / 576460752303423488⟩], ![⟨(-62659948554593 : ℚ) / 1152921504606846976, (-52026513996061 : ℚ) / 1152921504606846976⟩, ⟨(-568513327434713 : ℚ) / 1152921504606846976, (-540812257595811 : ℚ) / 1152921504606846976⟩, ⟨(-265918072025137 : ℚ) / 576460752303423488, (-252579624547819 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step21_accepted : step21.check = true := by
  apply step21.check_of_parts ABCFlow.N0ReturnTrace.Q0.step21_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0

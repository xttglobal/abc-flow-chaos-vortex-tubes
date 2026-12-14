/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState125
import ABCFlow.N0ReturnData.Q2TangentState124
import ABCFlow.N0ReturnTrace.Q2Step124

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step124 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step124
  inputBox := box124
  outputBox := box125
  tubeBox := ![![⟨(103563497446025 : ℚ) / 288230376151711744, (244942032451153 : ℚ) / 576460752303423488⟩, ⟨(139587039619587 : ℚ) / 576460752303423488, (11114221333179 : ℚ) / 36028797018963968⟩, ⟨(-569900595859219 : ℚ) / 1152921504606846976, (-247500617420177 : ℚ) / 576460752303423488⟩], ![⟨(453319662981477 : ℚ) / 288230376151711744, (1084855509665479 : ℚ) / 576460752303423488⟩, ⟨(660899893410925 : ℚ) / 576460752303423488, (104791902735527 : ℚ) / 72057594037927936⟩, ⟨(-2518905079308519 : ℚ) / 1152921504606846976, (-537138478174881 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step124_accepted : step124.check = true := by
  apply step124.check_of_parts ABCFlow.N0ReturnTrace.Q2.step124_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

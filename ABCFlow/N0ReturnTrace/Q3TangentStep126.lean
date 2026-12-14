/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState127
import ABCFlow.N0ReturnData.Q3TangentState126
import ABCFlow.N0ReturnTrace.Q3Step126

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step126 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step126
  inputBox := box126
  outputBox := box127
  tubeBox := ![![⟨(275906074411587 : ℚ) / 576460752303423488, (152572638989799 : ℚ) / 288230376151711744⟩, ⟨(209072426321017 : ℚ) / 576460752303423488, (236606522634397 : ℚ) / 576460752303423488⟩, ⟨(-171386616685713 : ℚ) / 288230376151711744, (-313864083905763 : ℚ) / 576460752303423488⟩], ![⟨(1211429724288799 : ℚ) / 576460752303423488, (1355838712439975 : ℚ) / 576460752303423488⟩, ⟨(484050800881625 : ℚ) / 288230376151711744, (551078750428579 : ℚ) / 288230376151711744⟩, ⟨(-3060682989215003 : ℚ) / 1152921504606846976, (-2764279716520137 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step126_accepted : step126.check = true := by
  apply step126.check_of_parts ABCFlow.N0ReturnTrace.Q3.step126_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

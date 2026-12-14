/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState33
import ABCFlow.Leg6Data.Q3TangentState32
import ABCFlow.Leg6Trace.Q3Step32

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step32 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step32
  inputBox := box32
  outputBox := box33
  tubeBox := ![![⟨(8893889152149 : ℚ) / 1152921504606846976, (2851459411855 : ℚ) / 288230376151711744⟩, ⟨(-41266844590823 : ℚ) / 1152921504606846976, (-9890087244541 : ℚ) / 288230376151711744⟩, ⟨(-4337133965913 : ℚ) / 288230376151711744, (-7538713800053 : ℚ) / 576460752303423488⟩], ![⟨(-205319016441587 : ℚ) / 1152921504606846976, (-79084234524099 : ℚ) / 576460752303423488⟩, ⟨(506478513320047 : ℚ) / 576460752303423488, (67839241544921 : ℚ) / 72057594037927936⟩, ⟨(623509538395751 : ℚ) / 576460752303423488, (656887054593719 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step32_accepted : step32.check = true := by
  apply step32.check_of_parts ABCFlow.Leg6Trace.Q3.step32_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

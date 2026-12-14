/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState69
import ABCFlow.Leg7Data.Q1TangentState68
import ABCFlow.Leg7Trace.Q1Step68

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step68 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step68
  inputBox := box68
  outputBox := box69
  tubeBox := ![![⟨(519700538394191 : ℚ) / 1152921504606846976, (36584339476873 : ℚ) / 72057594037927936⟩, ⟨(-282101046870127 : ℚ) / 576460752303423488, (-502499882503203 : ℚ) / 1152921504606846976⟩, ⟨(38496663399033 : ℚ) / 144115188075855872, (379488375834829 : ℚ) / 1152921504606846976⟩], ![⟨(1312142664495317 : ℚ) / 576460752303423488, (23528764065779 : ℚ) / 9007199254740992⟩, ⟨(-825350597304521 : ℚ) / 288230376151711744, (-2919084403001623 : ℚ) / 1152921504606846976⟩, ⟨(2031012648649959 : ℚ) / 1152921504606846976, (37545584595071 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step68_accepted : step68.check = true := by
  apply step68.check_of_parts ABCFlow.Leg7Trace.Q1.step68_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1

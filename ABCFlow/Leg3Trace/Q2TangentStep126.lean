/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState127
import ABCFlow.Leg3Data.Q2TangentState126
import ABCFlow.Leg3Trace.Q2Step126

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step126 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step126
  inputBox := box126
  outputBox := box127
  tubeBox := ![![⟨(480039659999301 : ℚ) / 1152921504606846976, (541077512512561 : ℚ) / 1152921504606846976⟩, ⟨(90505204998501 : ℚ) / 288230376151711744, (419994845531423 : ℚ) / 1152921504606846976⟩, ⟨(-608041057055239 : ℚ) / 1152921504606846976, (-548022795044877 : ℚ) / 1152921504606846976⟩], ![⟨(1181274794237389 : ℚ) / 576460752303423488, (1347415448714209 : ℚ) / 576460752303423488⟩, ⟨(470106220268529 : ℚ) / 288230376151711744, (2191847646591817 : ℚ) / 1152921504606846976⟩, ⟨(-3042902378423311 : ℚ) / 1152921504606846976, (-2703320011847445 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step126_accepted : step126.check = true := by
  apply step126.check_of_parts ABCFlow.Leg3Trace.Q2.step126_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2

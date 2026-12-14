/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState127
import ABCFlow.Leg2Data.Q1TangentState126
import ABCFlow.Leg2Trace.Q1Step126

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step126 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step126
  inputBox := box126
  outputBox := box127
  tubeBox := ![![⟨(16076326817691 : ℚ) / 36028797018963968, (568954727890511 : ℚ) / 1152921504606846976⟩, ⟨(97503929119449 : ℚ) / 288230376151711744, (220710034609921 : ℚ) / 576460752303423488⟩, ⟨(-159735351531371 : ℚ) / 288230376151711744, (-36572632837813 : ℚ) / 72057594037927936⟩], ![⟨(1203056517230407 : ℚ) / 576460752303423488, (2692284647109101 : ℚ) / 1152921504606846976⟩, ⟨(962117582646649 : ℚ) / 576460752303423488, (547555935681123 : ℚ) / 288230376151711744⟩, ⟨(-3038405723301353 : ℚ) / 1152921504606846976, (-2745112521360651 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step126_accepted : step126.check = true := by
  apply step126.check_of_parts ABCFlow.Leg2Trace.Q1.step126_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1

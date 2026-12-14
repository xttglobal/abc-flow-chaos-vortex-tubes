/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState102
import ABCFlow.Leg8Data.Q3TangentState101
import ABCFlow.Leg8Trace.Q3Step101

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step101 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step101
  inputBox := box101
  outputBox := box102
  tubeBox := ![![⟨(-222391912751099 : ℚ) / 1152921504606846976, (-95706943905971 : ℚ) / 576460752303423488⟩, ⟨(-530344392485795 : ℚ) / 576460752303423488, (-237720082870193 : ℚ) / 288230376151711744⟩, ⟨(-566294642554177 : ℚ) / 576460752303423488, (-511060922493623 : ℚ) / 576460752303423488⟩], ![⟨(-165565796342833 : ℚ) / 288230376151711744, (-33967129609305 : ℚ) / 72057594037927936⟩, ⟨(-1816707014487479 : ℚ) / 576460752303423488, (-50660529764973 : ℚ) / 18014398509481984⟩, ⟨(-470595853438605 : ℚ) / 144115188075855872, (-3376514735887773 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step101_accepted : step101.check = true := by
  apply step101.check_of_parts ABCFlow.Leg8Trace.Q3.step101_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState111
import ABCFlow.Leg8Data.Q1TangentState110
import ABCFlow.Leg8Trace.Q1Step110

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step110 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step110
  inputBox := box110
  outputBox := box111
  tubeBox := ![![⟨(8106009904725 : ℚ) / 576460752303423488, (2344393519561 : ℚ) / 72057594037927936⟩, ⟨(-173653971756063 : ℚ) / 576460752303423488, (-73249360941189 : ℚ) / 288230376151711744⟩, ⟨(-104105474060079 : ℚ) / 288230376151711744, (-183944888490637 : ℚ) / 576460752303423488⟩], ![⟨(168133111467609 : ℚ) / 1152921504606846976, (241880319171571 : ℚ) / 1152921504606846976⟩, ⟨(-1181960442954423 : ℚ) / 1152921504606846976, (-245953304645225 : ℚ) / 288230376151711744⟩, ⟨(-700500043221381 : ℚ) / 576460752303423488, (-1238396091694065 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step110_accepted : step110.check = true := by
  apply step110.check_of_parts ABCFlow.Leg8Trace.Q1.step110_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1

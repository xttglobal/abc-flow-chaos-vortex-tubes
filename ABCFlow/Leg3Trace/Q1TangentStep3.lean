/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState4
import ABCFlow.Leg3Data.Q1TangentState3
import ABCFlow.Leg3Trace.Q1Step3

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step3 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step3
  inputBox := box3
  outputBox := box4
  tubeBox := ![![⟨(-646917770523 : ℚ) / 1152921504606846976, (-150320425015 : ℚ) / 288230376151711744⟩, ⟨(-440107624157 : ℚ) / 288230376151711744, (-849452823617 : ℚ) / 576460752303423488⟩, ⟨(282643795887 : ℚ) / 576460752303423488, (46772155381 : ℚ) / 72057594037927936⟩], ![⟨(-377616779169407 : ℚ) / 1152921504606846976, (-186756242456345 : ℚ) / 576460752303423488⟩, ⟨(-10476660144841 : ℚ) / 1152921504606846976, (38172174500433 : ℚ) / 1152921504606846976⟩, ⟨(-27633665152605 : ℚ) / 576460752303423488, (-39196334861707 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step3_accepted : step3.check = true := by
  apply step3.check_of_parts ABCFlow.Leg3Trace.Q1.step3_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1

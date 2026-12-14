/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState122
import ABCFlow.Leg3Data.Q1TangentState121
import ABCFlow.Leg3Trace.Q1Step121

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step121 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step121
  inputBox := box121
  outputBox := box122
  tubeBox := ![![⟨(227459529229623 : ℚ) / 1152921504606846976, (135149707880587 : ℚ) / 576460752303423488⟩, ⟨(90977885997703 : ℚ) / 1152921504606846976, (17569282435033 : ℚ) / 144115188075855872⟩, ⟨(-87543592681251 : ℚ) / 288230376151711744, (-155367165579739 : ℚ) / 576460752303423488⟩], ![⟨(561552901263445 : ℚ) / 576460752303423488, (1346343421491983 : ℚ) / 1152921504606846976⟩, ⟨(275117544758569 : ℚ) / 576460752303423488, (800859611543769 : ℚ) / 1152921504606846976⟩, ⟨(-1693505182074635 : ℚ) / 1152921504606846976, (-366706398823943 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step121_accepted : step121.check = true := by
  apply step121.check_of_parts ABCFlow.Leg3Trace.Q1.step121_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1

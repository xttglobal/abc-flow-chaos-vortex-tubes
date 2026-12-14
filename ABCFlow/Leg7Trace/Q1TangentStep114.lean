/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState115
import ABCFlow.Leg7Data.Q1TangentState114
import ABCFlow.Leg7Trace.Q1Step114

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step114 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step114
  inputBox := box114
  outputBox := box115
  tubeBox := ![![⟨(73967779829313 : ℚ) / 1152921504606846976, (95147745179925 : ℚ) / 1152921504606846976⟩, ⟨(-57806013634763 : ℚ) / 288230376151711744, (-46203501817035 : ℚ) / 288230376151711744⟩, ⟨(-86093187813279 : ℚ) / 288230376151711744, (-316516016001217 : ℚ) / 1152921504606846976⟩], ![⟨(193306736575999 : ℚ) / 576460752303423488, (59008206116043 : ℚ) / 144115188075855872⟩, ⟨(-804163879454959 : ℚ) / 1152921504606846976, (-617268485840543 : ℚ) / 1152921504606846976⟩, ⟨(-156182997482095 : ℚ) / 144115188075855872, (-1153213242614959 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step114_accepted : step114.check = true := by
  apply step114.check_of_parts ABCFlow.Leg7Trace.Q1.step114_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1

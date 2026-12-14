/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState11
import ABCFlow.Leg4Data.Q1TangentState10
import ABCFlow.Leg4Trace.Q1Step10

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step10 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step10
  inputBox := box10
  outputBox := box11
  tubeBox := ![![⟨(145727443089 : ℚ) / 1152921504606846976, (311909090773 : ℚ) / 1152921504606846976⟩, ⟨(-1142822159241 : ℚ) / 1152921504606846976, (-1001389385451 : ℚ) / 1152921504606846976⟩, ⟨(138232987665 : ℚ) / 144115188075855872, (1144079357689 : ℚ) / 1152921504606846976⟩], ![⟨(-261049262675649 : ℚ) / 1152921504606846976, (-234951457989317 : ℚ) / 1152921504606846976⟩, ⟨(-67529072216741 : ℚ) / 288230376151711744, (-119601933398713 : ℚ) / 576460752303423488⟩, ⟨(-29051233280973 : ℚ) / 144115188075855872, (-203519199320375 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step10_accepted : step10.check = true := by
  apply step10.check_of_parts ABCFlow.Leg4Trace.Q1.step10_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1

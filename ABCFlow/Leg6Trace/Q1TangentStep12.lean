/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState13
import ABCFlow.Leg6Data.Q1TangentState12
import ABCFlow.Leg6Trace.Q1Step12

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step12 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step12
  inputBox := box12
  outputBox := box13
  tubeBox := ![![⟨(-4182686793977 : ℚ) / 288230376151711744, (-2024294542603 : ℚ) / 144115188075855872⟩, ⟨(-15779360987211 : ℚ) / 1152921504606846976, (-7318330113683 : ℚ) / 576460752303423488⟩, ⟨(977849720427 : ℚ) / 1152921504606846976, (1198946627497 : ℚ) / 1152921504606846976⟩], ![⟨(-37264350122633 : ℚ) / 576460752303423488, (-31743779941241 : ℚ) / 576460752303423488⟩, ⟨(163808031275651 : ℚ) / 1152921504606846976, (44970509090409 : ℚ) / 288230376151711744⟩, ⟨(198566390351121 : ℚ) / 1152921504606846976, (28291302938077 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step12_accepted : step12.check = true := by
  apply step12.check_of_parts ABCFlow.Leg6Trace.Q1.step12_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

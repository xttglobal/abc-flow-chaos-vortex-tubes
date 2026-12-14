/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState75
import ABCFlow.Leg3Data.Q2TangentState74
import ABCFlow.Leg3Trace.Q2Step74

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step74 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step74
  inputBox := box74
  outputBox := box75
  tubeBox := ![![⟨(22734281315175 : ℚ) / 144115188075855872, (205077259369429 : ℚ) / 1152921504606846976⟩, ⟨(-211550593115679 : ℚ) / 1152921504606846976, (-48370719556429 : ℚ) / 288230376151711744⟩, ⟨(-6739756623943 : ℚ) / 144115188075855872, (-9016350514753 : ℚ) / 576460752303423488⟩], ![⟨(435902942069675 : ℚ) / 576460752303423488, (258232950151651 : ℚ) / 288230376151711744⟩, ⟨(-1313106127732455 : ℚ) / 1152921504606846976, (-290697260954553 : ℚ) / 288230376151711744⟩, ⟨(70048867627589 : ℚ) / 576460752303423488, (42705174207579 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step74_accepted : step74.check = true := by
  apply step74.check_of_parts ABCFlow.Leg3Trace.Q2.step74_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2

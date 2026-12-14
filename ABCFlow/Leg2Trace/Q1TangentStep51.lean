/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState52
import ABCFlow.Leg2Data.Q1TangentState51
import ABCFlow.Leg2Trace.Q1Step51

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step51 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step51
  inputBox := box51
  outputBox := box52
  tubeBox := ![![⟨(98999632307605 : ℚ) / 576460752303423488, (57864923090299 : ℚ) / 288230376151711744⟩, ⟨(-2843887940833 : ℚ) / 18014398509481984, (-152450692772403 : ℚ) / 1152921504606846976⟩, ⟨(36325035107667 : ℚ) / 288230376151711744, (171473198521007 : ℚ) / 1152921504606846976⟩], ![⟨(1138666110086133 : ℚ) / 1152921504606846976, (670088379410455 : ℚ) / 576460752303423488⟩, ⟨(-765912661306229 : ℚ) / 576460752303423488, (-1368020555694841 : ℚ) / 1152921504606846976⟩, ⟨(65444369475999 : ℚ) / 144115188075855872, (360080316314277 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step51_accepted : step51.check = true := by
  apply step51.check_of_parts ABCFlow.Leg2Trace.Q1.step51_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1

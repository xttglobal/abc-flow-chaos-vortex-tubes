/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState90
import ABCFlow.Leg4Data.Q1TangentState89
import ABCFlow.Leg4Trace.Q1Step89

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step89 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step89
  inputBox := box89
  outputBox := box90
  tubeBox := ![![⟨(-1598482822901 : ℚ) / 576460752303423488, (5450706017377 : ℚ) / 288230376151711744⟩, ⟨(-573111912789725 : ℚ) / 1152921504606846976, (-501894600775439 : ℚ) / 1152921504606846976⟩, ⟨(-77573789852379 : ℚ) / 144115188075855872, (-276128087865549 : ℚ) / 576460752303423488⟩], ![⟨(-74201113811443 : ℚ) / 1152921504606846976, (1287875408267 : ℚ) / 144115188075855872⟩, ⟨(-255068292696913 : ℚ) / 144115188075855872, (-1790502535695851 : ℚ) / 1152921504606846976⟩, ⟨(-2017543030868233 : ℚ) / 1152921504606846976, (-1763563064730491 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step89_accepted : step89.check = true := by
  apply step89.check_of_parts ABCFlow.Leg4Trace.Q1.step89_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1

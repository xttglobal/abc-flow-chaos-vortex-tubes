/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState93
import ABCFlow.Leg3Data.Q1TangentState92
import ABCFlow.Leg3Trace.Q1Step92

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step92 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step92
  inputBox := box92
  outputBox := box93
  tubeBox := ![![⟨(-8590020053579 : ℚ) / 72057594037927936, (-105701758732539 : ℚ) / 1152921504606846976⟩, ⟨(-870375720219041 : ℚ) / 1152921504606846976, (-783313350222249 : ℚ) / 1152921504606846976⟩, ⟨(-449554833798483 : ℚ) / 576460752303423488, (-407115296771425 : ℚ) / 576460752303423488⟩], ![⟨(-290859641365681 : ℚ) / 576460752303423488, (-231616075603475 : ℚ) / 576460752303423488⟩, ⟨(-3558484019357729 : ℚ) / 1152921504606846976, (-3195275051306781 : ℚ) / 1152921504606846976⟩, ⟨(-3514618091150835 : ℚ) / 1152921504606846976, (-3150179210452277 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step92_accepted : step92.check = true := by
  apply step92.check_of_parts ABCFlow.Leg3Trace.Q1.step92_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1

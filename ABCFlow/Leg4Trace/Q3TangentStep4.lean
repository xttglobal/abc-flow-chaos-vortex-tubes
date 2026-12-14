/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState5
import ABCFlow.Leg4Data.Q3TangentState4
import ABCFlow.Leg4Trace.Q3Step4

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step4 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step4
  inputBox := box4
  outputBox := box5
  tubeBox := ![![⟨(-142282921949 : ℚ) / 288230376151711744, (-504345718289 : ℚ) / 1152921504606846976⟩, ⟨(-826158399159 : ℚ) / 576460752303423488, (-1621888176303 : ℚ) / 1152921504606846976⟩, ⟨(339021928761 : ℚ) / 576460752303423488, (414781801997 : ℚ) / 576460752303423488⟩], ![⟨(-373130080722575 : ℚ) / 1152921504606846976, (-182280475506975 : ℚ) / 576460752303423488⟩, ⟨(-56056390156767 : ℚ) / 1152921504606846976, (-7841171505093 : ℚ) / 1152921504606846976⟩, ⟨(-37338597260285 : ℚ) / 576460752303423488, (-3488237897219 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step4_accepted : step4.check = true := by
  apply step4.check_of_parts ABCFlow.Leg4Trace.Q3.step4_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3

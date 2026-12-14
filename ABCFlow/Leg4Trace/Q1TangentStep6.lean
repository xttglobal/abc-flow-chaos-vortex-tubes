/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState7
import ABCFlow.Leg4Data.Q1TangentState6
import ABCFlow.Leg4Trace.Q1Step6

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step6 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step6
  inputBox := box6
  outputBox := box7
  tubeBox := ![![⟨(-207688067955 : ℚ) / 576460752303423488, (-299742183695 : ℚ) / 1152921504606846976⟩, ⟨(-1591922370445 : ℚ) / 1152921504606846976, (-755795863573 : ℚ) / 576460752303423488⟩, ⟨(449700566861 : ℚ) / 576460752303423488, (498192982773 : ℚ) / 576460752303423488⟩], ![⟨(-351315417593921 : ℚ) / 1152921504606846976, (-332887051026867 : ℚ) / 1152921504606846976⟩, ⟨(-140718923893287 : ℚ) / 1152921504606846976, (-96911500721593 : ℚ) / 1152921504606846976⟩, ⟨(-30187011168663 : ℚ) / 288230376151711744, (-96139206675897 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step6_accepted : step6.check = true := by
  apply step6.check_of_parts ABCFlow.Leg4Trace.Q1.step6_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1

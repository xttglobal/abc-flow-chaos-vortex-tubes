/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState43
import ABCFlow.Leg7Data.Q3TangentState42
import ABCFlow.Leg7Trace.Q3Step42

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step42 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step42
  inputBox := box42
  outputBox := box43
  tubeBox := ![![⟨(49325168769829 : ℚ) / 1152921504606846976, (57564772882895 : ℚ) / 1152921504606846976⟩, ⟨(-35091142269503 : ℚ) / 1152921504606846976, (-14530664365933 : ℚ) / 576460752303423488⟩, ⟨(33421050572319 : ℚ) / 1152921504606846976, (39091459711683 : ℚ) / 1152921504606846976⟩], ![⟨(118312363045035 : ℚ) / 576460752303423488, (17586965539323 : ℚ) / 72057594037927936⟩, ⟨(-907535842006833 : ℚ) / 1152921504606846976, (-895830807656623 : ℚ) / 1152921504606846976⟩, ⟨(-272199199447343 : ℚ) / 576460752303423488, (-243555613609937 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step42_accepted : step42.check = true := by
  apply step42.check_of_parts ABCFlow.Leg7Trace.Q3.step42_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3

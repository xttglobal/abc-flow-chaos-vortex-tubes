/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState72
import ABCFlow.Leg4Data.Q0TangentState71
import ABCFlow.Leg4Trace.Q0Step71

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step71 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step71
  inputBox := box71
  outputBox := box72
  tubeBox := ![![⟨(312869179207283 : ℚ) / 1152921504606846976, (360933661591579 : ℚ) / 1152921504606846976⟩, ⟨(-353557276359987 : ℚ) / 1152921504606846976, (-153924845715471 : ℚ) / 576460752303423488⟩, ⟨(58687755747553 : ℚ) / 576460752303423488, (173904181177011 : ℚ) / 1152921504606846976⟩], ![⟨(11734847164219 : ℚ) / 9007199254740992, (1787204430646621 : ℚ) / 1152921504606846976⟩, ⟨(-508524660585623 : ℚ) / 288230376151711744, (-1745503190724757 : ℚ) / 1152921504606846976⟩, ⟨(1002597054463365 : ℚ) / 1152921504606846976, (648708585579807 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step71_accepted : step71.check = true := by
  apply step71.check_of_parts ABCFlow.Leg4Trace.Q0.step71_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0

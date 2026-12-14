/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState120
import ABCFlow.Leg7Data.Q1TangentState119
import ABCFlow.Leg7Trace.Q1Step119

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step119 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step119
  inputBox := box119
  outputBox := box120
  tubeBox := ![![⟨(181747496179757 : ℚ) / 1152921504606846976, (218362034540949 : ℚ) / 1152921504606846976⟩, ⟨(-14932707291945 : ℚ) / 576460752303423488, (19537898160973 : ℚ) / 1152921504606846976⟩, ⟨(-342664639862741 : ℚ) / 1152921504606846976, (-318441259261115 : ℚ) / 1152921504606846976⟩], ![⟨(799593166499397 : ℚ) / 1152921504606846976, (965490963691515 : ℚ) / 1152921504606846976⟩, ⟨(-4717089850645 : ℚ) / 1152921504606846976, (208923386199411 : ℚ) / 1152921504606846976⟩, ⟨(-691293513498313 : ℚ) / 576460752303423488, (-1244600713060139 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step119_accepted : step119.check = true := by
  apply step119.check_of_parts ABCFlow.Leg7Trace.Q1.step119_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1

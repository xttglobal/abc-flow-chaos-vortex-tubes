/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState116
import ABCFlow.Leg7Data.Q2TangentState115
import ABCFlow.Leg7Trace.Q2Step115

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step115 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step115
  inputBox := box115
  outputBox := box116
  tubeBox := ![![⟨(92176238621039 : ℚ) / 1152921504606846976, (28735945382713 : ℚ) / 288230376151711744⟩, ⟨(-191259224978109 : ℚ) / 1152921504606846976, (-146322804514205 : ℚ) / 1152921504606846976⟩, ⟨(-40977874748041 : ℚ) / 144115188075855872, (-153364219185151 : ℚ) / 576460752303423488⟩], ![⟨(454229823088951 : ℚ) / 1152921504606846976, (549835272010151 : ℚ) / 1152921504606846976⟩, ⟨(-653569520117097 : ℚ) / 1152921504606846976, (-468547745216461 : ℚ) / 1152921504606846976⟩, ⟨(-1212920885799601 : ℚ) / 1152921504606846976, (-570524093829633 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step115_accepted : step115.check = true := by
  apply step115.check_of_parts ABCFlow.Leg7Trace.Q2.step115_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

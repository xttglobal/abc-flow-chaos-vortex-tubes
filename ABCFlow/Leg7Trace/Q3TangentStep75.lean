/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState76
import ABCFlow.Leg7Data.Q3TangentState75
import ABCFlow.Leg7Trace.Q3Step75

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step75 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step75
  inputBox := box75
  outputBox := box76
  tubeBox := ![![⟨(235350986372673 : ℚ) / 1152921504606846976, (265710827386697 : ℚ) / 1152921504606846976⟩, ⟨(-68676254549149 : ℚ) / 288230376151711744, (-125544978975179 : ℚ) / 576460752303423488⟩, ⟨(-69960856054385 : ℚ) / 1152921504606846976, (-5822977082909 : ℚ) / 288230376151711744⟩], ![⟨(978544053806533 : ℚ) / 1152921504606846976, (290295307452189 : ℚ) / 288230376151711744⟩, ⟨(-369762935945733 : ℚ) / 288230376151711744, (-1309578755125175 : ℚ) / 1152921504606846976⟩, ⟨(36889953988729 : ℚ) / 288230376151711744, (374928413973925 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step75_accepted : step75.check = true := by
  apply step75.check_of_parts ABCFlow.Leg7Trace.Q3.step75_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3

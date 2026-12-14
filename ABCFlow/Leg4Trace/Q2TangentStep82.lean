/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState83
import ABCFlow.Leg4Data.Q2TangentState82
import ABCFlow.Leg4Trace.Q2Step82

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step82 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step82
  inputBox := box82
  outputBox := box83
  tubeBox := ![![⟨(7114282805755 : ℚ) / 72057594037927936, (15620533925907 : ℚ) / 144115188075855872⟩, ⟨(-125758533827683 : ℚ) / 576460752303423488, (-231681858441145 : ℚ) / 1152921504606846976⟩, ⟨(-273789017707803 : ℚ) / 1152921504606846976, (-59834812502341 : ℚ) / 288230376151711744⟩], ![⟨(356742350513679 : ℚ) / 1152921504606846976, (416925824141693 : ℚ) / 1152921504606846976⟩, ⟨(-1018912346904113 : ℚ) / 1152921504606846976, (-963912785574257 : ℚ) / 1152921504606846976⟩, ⟨(-772293351455001 : ℚ) / 1152921504606846976, (-632685386786775 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step82_accepted : step82.check = true := by
  apply step82.check_of_parts ABCFlow.Leg4Trace.Q2.step82_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2

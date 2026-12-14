/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState14
import ABCFlow.Leg7Data.Q3TangentState13
import ABCFlow.Leg7Trace.Q3Step13

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step13 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step13
  inputBox := box13
  outputBox := box14
  tubeBox := ![![⟨(796161852375 : ℚ) / 1152921504606846976, (503398606139 : ℚ) / 576460752303423488⟩, ⟨(-480466707321 : ℚ) / 576460752303423488, (-806074078879 : ℚ) / 1152921504606846976⟩, ⟨(1529113837717 : ℚ) / 1152921504606846976, (1619354305405 : ℚ) / 1152921504606846976⟩], ![⟨(-185871548207887 : ℚ) / 1152921504606846976, (-40664150502085 : ℚ) / 288230376151711744⟩, ⟨(-175733230753899 : ℚ) / 576460752303423488, (-323522546466699 : ℚ) / 1152921504606846976⟩, ⟨(-326129577542805 : ℚ) / 1152921504606846976, (-148768838250229 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step13_accepted : step13.check = true := by
  apply step13.check_of_parts ABCFlow.Leg7Trace.Q3.step13_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3

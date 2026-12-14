/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState108
import ABCFlow.Leg4Data.Q1TangentState107
import ABCFlow.Leg4Trace.Q1Step107

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step107 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step107
  inputBox := box107
  outputBox := box108
  tubeBox := ![![⟨(-86116362490219 : ℚ) / 1152921504606846976, (-57427694855067 : ℚ) / 1152921504606846976⟩, ⟨(-625721177084853 : ℚ) / 1152921504606846976, (-538337436513239 : ℚ) / 1152921504606846976⟩, ⟨(-684591887989859 : ℚ) / 1152921504606846976, (-297217742017353 : ℚ) / 576460752303423488⟩], ![⟨(-200230633604061 : ℚ) / 1152921504606846976, (-5979662764585 : ℚ) / 72057594037927936⟩, ⟨(-2177365478920713 : ℚ) / 1152921504606846976, (-930164394803255 : ℚ) / 576460752303423488⟩, ⟨(-2313942912746273 : ℚ) / 1152921504606846976, (-1994713462110883 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step107_accepted : step107.check = true := by
  apply step107.check_of_parts ABCFlow.Leg4Trace.Q1.step107_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1

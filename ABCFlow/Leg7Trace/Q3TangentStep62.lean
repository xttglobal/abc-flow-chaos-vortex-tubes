/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState63
import ABCFlow.Leg7Data.Q3TangentState62
import ABCFlow.Leg7Trace.Q3Step62

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step62 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step62
  inputBox := box62
  outputBox := box63
  tubeBox := ![![⟨(763606264017147 : ℚ) / 1152921504606846976, (801382641517219 : ℚ) / 1152921504606846976⟩, ⟨(-744793550511233 : ℚ) / 1152921504606846976, (-700528885609477 : ℚ) / 1152921504606846976⟩, ⟨(293182292365435 : ℚ) / 576460752303423488, (614314379710431 : ℚ) / 1152921504606846976⟩], ![⟨(2050152836114831 : ℚ) / 576460752303423488, (2155341146497269 : ℚ) / 576460752303423488⟩, ⟨(-4469444992620689 : ℚ) / 1152921504606846976, (-264278941305807 : ℚ) / 72057594037927936⟩, ⟨(3318830790510137 : ℚ) / 1152921504606846976, (1766489733606377 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step62_accepted : step62.check = true := by
  apply step62.check_of_parts ABCFlow.Leg7Trace.Q3.step62_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3

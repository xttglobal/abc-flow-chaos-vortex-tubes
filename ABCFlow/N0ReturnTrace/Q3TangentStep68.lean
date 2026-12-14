/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState69
import ABCFlow.N0ReturnData.Q3TangentState68
import ABCFlow.N0ReturnTrace.Q3Step68

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step68 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step68
  inputBox := box68
  outputBox := box69
  tubeBox := ![![⟨(400413047091283 : ℚ) / 1152921504606846976, (456869115392825 : ℚ) / 1152921504606846976⟩, ⟨(-441229676222145 : ℚ) / 1152921504606846976, (-387826260807021 : ℚ) / 1152921504606846976⟩, ⟨(206153032273649 : ℚ) / 1152921504606846976, (268357167379107 : ℚ) / 1152921504606846976⟩], ![⟨(1020551423608713 : ℚ) / 576460752303423488, (2382619203410107 : ℚ) / 1152921504606846976⟩, ⟨(-2646301656585349 : ℚ) / 1152921504606846976, (-2306138485980971 : ℚ) / 1152921504606846976⟩, ⟨(1503941388398717 : ℚ) / 1152921504606846976, (1835755878240715 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step68_accepted : step68.check = true := by
  apply step68.check_of_parts ABCFlow.N0ReturnTrace.Q3.step68_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

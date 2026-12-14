/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState8
import ABCFlow.N0ReturnData.Q3TangentState7
import ABCFlow.N0ReturnTrace.Q3Step7

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step7 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step7
  inputBox := box7
  outputBox := box8
  tubeBox := ![![⟨(-22884997601 : ℚ) / 72057594037927936, (-197616664149 : ℚ) / 1152921504606846976⟩, ⟨(-1857962407191 : ℚ) / 1152921504606846976, (-861075997707 : ℚ) / 576460752303423488⟩, ⟨(598421857137 : ℚ) / 576460752303423488, (1284267164231 : ℚ) / 1152921504606846976⟩], ![⟨(-41680517381189 : ℚ) / 144115188075855872, (-310901421674263 : ℚ) / 1152921504606846976⟩, ⟨(-178648416404633 : ℚ) / 1152921504606846976, (-4324520724675 : ℚ) / 36028797018963968⟩, ⟨(-73257445194523 : ℚ) / 576460752303423488, (-119733430146239 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step7_accepted : step7.check = true := by
  apply step7.check_of_parts ABCFlow.N0ReturnTrace.Q3.step7_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

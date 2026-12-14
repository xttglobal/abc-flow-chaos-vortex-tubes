/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState109
import ABCFlow.N0ReturnData.Q3TangentState108
import ABCFlow.N0ReturnTrace.Q3Step108

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step108 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step108
  inputBox := box108
  outputBox := box109
  tubeBox := ![![⟨(-22304045873053 : ℚ) / 1152921504606846976, (103511827985 : ℚ) / 144115188075855872⟩, ⟨(-420956538325769 : ℚ) / 1152921504606846976, (-358793865889733 : ℚ) / 1152921504606846976⟩, ⟨(-59636468565981 : ℚ) / 144115188075855872, (-415408387980819 : ℚ) / 1152921504606846976⟩], ![⟨(16328487222863 : ℚ) / 576460752303423488, (118268834736227 : ℚ) / 1152921504606846976⟩, ⟨(-770776933647691 : ℚ) / 576460752303423488, (-1303495647183201 : ℚ) / 1152921504606846976⟩, ⟨(-1700239098039397 : ℚ) / 1152921504606846976, (-1476683381881611 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step108_accepted : step108.check = true := by
  apply step108.check_of_parts ABCFlow.N0ReturnTrace.Q3.step108_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

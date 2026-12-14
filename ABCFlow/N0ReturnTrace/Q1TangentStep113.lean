/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState114
import ABCFlow.N0ReturnData.Q1TangentState113
import ABCFlow.N0ReturnTrace.Q1Step113

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step113 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step113
  inputBox := box113
  outputBox := box114
  tubeBox := ![![⟨(67411065646899 : ℚ) / 1152921504606846976, (86001829168841 : ℚ) / 1152921504606846976⟩, ⟨(-99016012188739 : ℚ) / 576460752303423488, (-157904562783803 : ℚ) / 1152921504606846976⟩, ⟨(-75539253022823 : ℚ) / 288230376151711744, (-139535935097555 : ℚ) / 576460752303423488⟩], ![⟨(177109301553733 : ℚ) / 576460752303423488, (430085018238317 : ℚ) / 1152921504606846976⟩, ⟨(-86482511698181 : ℚ) / 144115188075855872, (-528606387248123 : ℚ) / 1152921504606846976⟩, ⟨(-1119233607916511 : ℚ) / 1152921504606846976, (-1040934959908869 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step113_accepted : step113.check = true := by
  apply step113.check_of_parts ABCFlow.N0ReturnTrace.Q1.step113_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1

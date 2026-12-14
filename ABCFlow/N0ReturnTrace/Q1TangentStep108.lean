/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState109
import ABCFlow.N0ReturnData.Q1TangentState108
import ABCFlow.N0ReturnTrace.Q1Step108

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step108 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step108
  inputBox := box108
  outputBox := box109
  tubeBox := ![![⟨(-21887329525821 : ℚ) / 1152921504606846976, (72390320311 : ℚ) / 72057594037927936⟩, ⟨(-419145102848509 : ℚ) / 1152921504606846976, (-178623444947421 : ℚ) / 576460752303423488⟩, ⟨(-237617338704669 : ℚ) / 576460752303423488, (-206927761476857 : ℚ) / 576460752303423488⟩], ![⟨(17289868521673 : ℚ) / 576460752303423488, (119185132668395 : ℚ) / 1152921504606846976⟩, ⟨(-1522811524440949 : ℚ) / 1152921504606846976, (-1287534361721845 : ℚ) / 1152921504606846976⟩, ⟨(-840082857313999 : ℚ) / 576460752303423488, (-1459536308621203 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step108_accepted : step108.check = true := by
  apply step108.check_of_parts ABCFlow.N0ReturnTrace.Q1.step108_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState103
import ABCFlow.N0ReturnData.Q2TangentState102
import ABCFlow.N0ReturnTrace.Q2Step102

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step102 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step102
  inputBox := box102
  outputBox := box103
  tubeBox := ![![⟨(-177511271636987 : ℚ) / 1152921504606846976, (-146882221140299 : ℚ) / 1152921504606846976⟩, ⟨(-881884351958529 : ℚ) / 1152921504606846976, (-780722147243611 : ℚ) / 1152921504606846976⟩, ⟨(-948185079375975 : ℚ) / 1152921504606846976, (-845002041361959 : ℚ) / 1152921504606846976⟩], ![⟨(-268688178214999 : ℚ) / 576460752303423488, (-208441545848843 : ℚ) / 576460752303423488⟩, ⟨(-3201001672386139 : ℚ) / 1152921504606846976, (-1410843921801633 : ℚ) / 576460752303423488⟩, ⟨(-3335224669377369 : ℚ) / 1152921504606846976, (-184642535376753 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step102_accepted : step102.check = true := by
  apply step102.check_of_parts ABCFlow.N0ReturnTrace.Q2.step102_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

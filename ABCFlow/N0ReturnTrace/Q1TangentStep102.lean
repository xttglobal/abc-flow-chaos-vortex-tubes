/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState103
import ABCFlow.N0ReturnData.Q1TangentState102
import ABCFlow.N0ReturnTrace.Q1Step102

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step102 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step102
  inputBox := box102
  outputBox := box103
  tubeBox := ![![⟨(-177106529520023 : ℚ) / 1152921504606846976, (-146504778317637 : ℚ) / 1152921504606846976⟩, ⟨(-110028424672025 : ℚ) / 144115188075855872, (-389582101529979 : ℚ) / 576460752303423488⟩, ⟨(-473219689501615 : ℚ) / 576460752303423488, (-843394046171607 : ℚ) / 1152921504606846976⟩], ![⟨(-533411486561217 : ℚ) / 1152921504606846976, (-206749566986869 : ℚ) / 576460752303423488⟩, ⟨(-397799326272845 : ℚ) / 144115188075855872, (-2804938751073285 : ℚ) / 1152921504606846976⟩, ⟨(-51805194831187 : ℚ) / 18014398509481984, (-2936619082180677 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step102_accepted : step102.check = true := by
  apply step102.check_of_parts ABCFlow.N0ReturnTrace.Q1.step102_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1

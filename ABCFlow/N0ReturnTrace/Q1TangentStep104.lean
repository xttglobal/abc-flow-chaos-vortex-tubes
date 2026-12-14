/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState105
import ABCFlow.N0ReturnData.Q1TangentState104
import ABCFlow.N0ReturnTrace.Q1Step104

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step104 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step104
  inputBox := box104
  outputBox := box105
  tubeBox := ![![⟨(-120703892218435 : ℚ) / 1152921504606846976, (-90362443781801 : ℚ) / 1152921504606846976⟩, ⟨(-700442193848659 : ℚ) / 1152921504606846976, (-151653229464191 : ℚ) / 288230376151711744⟩, ⟨(-95218431523691 : ℚ) / 144115188075855872, (-332198380044653 : ℚ) / 576460752303423488⟩], ![⟨(-161512301076059 : ℚ) / 576460752303423488, (-51684004029581 : ℚ) / 288230376151711744⟩, ⟨(-2539540705552523 : ℚ) / 1152921504606846976, (-2189811309291187 : ℚ) / 1152921504606846976⟩, ⟨(-2670480955629097 : ℚ) / 1152921504606846976, (-2315445597574013 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step104_accepted : step104.check = true := by
  apply step104.check_of_parts ABCFlow.N0ReturnTrace.Q1.step104_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1

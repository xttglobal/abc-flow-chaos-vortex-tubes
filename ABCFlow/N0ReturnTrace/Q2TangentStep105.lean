/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState106
import ABCFlow.N0ReturnData.Q2TangentState105
import ABCFlow.N0ReturnTrace.Q2Step105

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step105 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step105
  inputBox := box105
  outputBox := box106
  tubeBox := ![![⟨(-93810622420871 : ℚ) / 1152921504606846976, (-32316439413363 : ℚ) / 576460752303423488⟩, ⟨(-310052022731233 : ℚ) / 576460752303423488, (-8343270106851 : ℚ) / 18014398509481984⟩, ⟨(-678684563087201 : ℚ) / 1152921504606846976, (-147236166483175 : ℚ) / 288230376151711744⟩], ![⟨(-112814857823155 : ℚ) / 576460752303423488, (-28746501338321 : ℚ) / 288230376151711744⟩, ⟨(-2260045373872701 : ℚ) / 1152921504606846976, (-1936998315148791 : ℚ) / 1152921504606846976⟩, ⟨(-149443533460069 : ℚ) / 72057594037927936, (-2063597825200993 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step105_accepted : step105.check = true := by
  apply step105.check_of_parts ABCFlow.N0ReturnTrace.Q2.step105_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

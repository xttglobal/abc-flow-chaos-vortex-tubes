/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState106
import ABCFlow.N0ReturnData.Q1TangentState105
import ABCFlow.N0ReturnTrace.Q1Step105

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step105 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step105
  inputBox := box105
  outputBox := box106
  tubeBox := ![![⟨(-93490822485253 : ℚ) / 1152921504606846976, (-16089751783651 : ℚ) / 288230376151711744⟩, ⟨(-618819084503021 : ℚ) / 1152921504606846976, (-532853340798735 : ℚ) / 1152921504606846976⟩, ⟨(-338666056130229 : ℚ) / 576460752303423488, (-587768303292487 : ℚ) / 1152921504606846976⟩], ![⟨(-55806174981709 : ℚ) / 288230376151711744, (-113196343534269 : ℚ) / 1152921504606846976⟩, ⟨(-2246495209936887 : ℚ) / 1152921504606846976, (-1925323626547351 : ℚ) / 1152921504606846976⟩, ⟨(-297083020848257 : ℚ) / 144115188075855872, (-2051125855425497 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step105_accepted : step105.check = true := by
  apply step105.check_of_parts ABCFlow.N0ReturnTrace.Q1.step105_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1

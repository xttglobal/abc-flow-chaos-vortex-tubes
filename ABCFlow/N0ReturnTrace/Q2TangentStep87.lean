/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState88
import ABCFlow.N0ReturnData.Q2TangentState87
import ABCFlow.N0ReturnTrace.Q2Step87

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step87 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step87
  inputBox := box87
  outputBox := box88
  tubeBox := ![![⟨(481305738665 : ℚ) / 576460752303423488, (26853607373909 : ℚ) / 1152921504606846976⟩, ⟨(-138993946562065 : ℚ) / 288230376151711744, (-121792612255281 : ℚ) / 288230376151711744⟩, ⟨(-151311331210743 : ℚ) / 288230376151711744, (-269399305192777 : ℚ) / 576460752303423488⟩], ![⟨(-71074648333547 : ℚ) / 1152921504606846976, (20111075793163 : ℚ) / 1152921504606846976⟩, ⟨(-2078424041111453 : ℚ) / 1152921504606846976, (-914808940898037 : ℚ) / 576460752303423488⟩, ⟨(-2040059149438797 : ℚ) / 1152921504606846976, (-446117397706809 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step87_accepted : step87.check = true := by
  apply step87.check_of_parts ABCFlow.N0ReturnTrace.Q2.step87_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

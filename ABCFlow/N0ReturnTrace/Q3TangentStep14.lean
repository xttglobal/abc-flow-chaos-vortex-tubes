/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState15
import ABCFlow.N0ReturnData.Q3TangentState14
import ABCFlow.N0ReturnTrace.Q3Step14

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step14 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step14
  inputBox := box14
  outputBox := box15
  tubeBox := ![![⟨(502164838337 : ℚ) / 576460752303423488, (152293453541 : ℚ) / 144115188075855872⟩, ⟨(-776935942661 : ℚ) / 1152921504606846976, (-159041795971 : ℚ) / 288230376151711744⟩, ⟨(816450436831 : ℚ) / 576460752303423488, (1746823494041 : ℚ) / 1152921504606846976⟩], ![⟨(-41496205709807 : ℚ) / 288230376151711744, (-144365925163891 : ℚ) / 1152921504606846976⟩, ⟨(-377544365296999 : ℚ) / 1152921504606846976, (-350904258194273 : ℚ) / 1152921504606846976⟩, ⟨(-171808255085279 : ℚ) / 576460752303423488, (-315708057643339 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step14_accepted : step14.check = true := by
  apply step14.check_of_parts ABCFlow.N0ReturnTrace.Q3.step14_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

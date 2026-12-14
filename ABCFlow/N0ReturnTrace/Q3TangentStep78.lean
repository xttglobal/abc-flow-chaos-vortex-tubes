/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState79
import ABCFlow.N0ReturnData.Q3TangentState78
import ABCFlow.N0ReturnTrace.Q3Step78

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step78 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step78
  inputBox := box78
  outputBox := box79
  tubeBox := ![![⟨(36716563719623 : ℚ) / 288230376151711744, (80593816512917 : ℚ) / 576460752303423488⟩, ⟨(-110066179312941 : ℚ) / 576460752303423488, (-212604955394981 : ℚ) / 1152921504606846976⟩, ⟨(-49511553637727 : ℚ) / 288230376151711744, (-41221276669115 : ℚ) / 288230376151711744⟩], ![⟨(523832646224419 : ℚ) / 1152921504606846976, (609901787718659 : ℚ) / 1152921504606846976⟩, ⟨(-1032641373274693 : ℚ) / 1152921504606846976, (-995721728854687 : ℚ) / 1152921504606846976⟩, ⟨(-480485340673537 : ℚ) / 1152921504606846976, (-41300436656945 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step78_accepted : step78.check = true := by
  apply step78.check_of_parts ABCFlow.N0ReturnTrace.Q3.step78_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

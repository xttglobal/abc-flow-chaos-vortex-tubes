/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState115
import ABCFlow.N0ReturnData.Q3TangentState114
import ABCFlow.N0ReturnTrace.Q3Step114

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step114 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step114
  inputBox := box114
  outputBox := box115
  tubeBox := ![![⟨(83701726232329 : ℚ) / 1152921504606846976, (103645170590545 : ℚ) / 1152921504606846976⟩, ⟨(-81616345789241 : ℚ) / 576460752303423488, (-1942408766295 : ℚ) / 18014398509481984⟩, ⟨(-288748439957633 : ℚ) / 1152921504606846976, (-33948979453467 : ℚ) / 144115188075855872⟩], ![⟨(417611052570881 : ℚ) / 1152921504606846976, (62790882674861 : ℚ) / 144115188075855872⟩, ⟨(-559822160805067 : ℚ) / 1152921504606846976, (-99380038842025 : ℚ) / 288230376151711744⟩, ⟨(-1094890654227963 : ℚ) / 1152921504606846976, (-1038342505180459 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step114_accepted : step114.check = true := by
  apply step114.check_of_parts ABCFlow.N0ReturnTrace.Q3.step114_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

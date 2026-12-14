/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState51
import ABCFlow.N0ReturnData.Q1TangentState50
import ABCFlow.N0ReturnTrace.Q1Step50

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step50 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step50
  inputBox := box50
  outputBox := box51
  tubeBox := ![![⟨(90897952851195 : ℚ) / 576460752303423488, (212871577080861 : ℚ) / 1152921504606846976⟩, ⟨(-163912518724523 : ℚ) / 1152921504606846976, (-136958249691283 : ℚ) / 1152921504606846976⟩, ⟨(132109990126463 : ℚ) / 1152921504606846976, (156212279161595 : ℚ) / 1152921504606846976⟩], ![⟨(969670417867955 : ℚ) / 1152921504606846976, (142978131105645 : ℚ) / 144115188075855872⟩, ⟨(-343210942961889 : ℚ) / 288230376151711744, (-618883338130957 : ℚ) / 576460752303423488⟩, ⟨(44209163174043 : ℚ) / 144115188075855872, (263224144714091 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step50_accepted : step50.check = true := by
  apply step50.check_of_parts ABCFlow.N0ReturnTrace.Q1.step50_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1

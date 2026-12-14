/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState114
import ABCFlow.N0ReturnData.Q2TangentState113
import ABCFlow.N0ReturnTrace.Q2Step113

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step113 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step113
  inputBox := box113
  outputBox := box114
  tubeBox := ![![⟨(4207537293037 : ℚ) / 72057594037927936, (85925749602255 : ℚ) / 1152921504606846976⟩, ⟨(-24819743995959 : ℚ) / 144115188075855872, (-158365759493629 : ℚ) / 1152921504606846976⟩, ⟨(-151293441764455 : ℚ) / 576460752303423488, (-279411277934001 : ℚ) / 1152921504606846976⟩], ![⟨(354932202103883 : ℚ) / 1152921504606846976, (107776040815499 : ℚ) / 288230376151711744⟩, ⟨(-348365591882009 : ℚ) / 576460752303423488, (-66581568106367 : ℚ) / 144115188075855872⟩, ⟨(-1124968848852773 : ℚ) / 1152921504606846976, (-522990640298127 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step113_accepted : step113.check = true := by
  apply step113.check_of_parts ABCFlow.N0ReturnTrace.Q2.step113_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

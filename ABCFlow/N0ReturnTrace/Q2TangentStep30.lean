/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState31
import ABCFlow.N0ReturnData.Q2TangentState30
import ABCFlow.N0ReturnTrace.Q2Step30

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step30 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step30
  inputBox := box30
  outputBox := box31
  tubeBox := ![![⟨(4490950015929 : ℚ) / 576460752303423488, (10293231308107 : ℚ) / 1152921504606846976⟩, ⟨(-3318709405169 : ℚ) / 1152921504606846976, (-2622087878853 : ℚ) / 1152921504606846976⟩, ⟨(224538082275 : ℚ) / 36028797018963968, (2006441201203 : ℚ) / 288230376151711744⟩], ![⟨(3210173745753 : ℚ) / 288230376151711744, (11064311229871 : ℚ) / 576460752303423488⟩, ⟨(-190604650319041 : ℚ) / 288230376151711744, (-46607109170101 : ℚ) / 72057594037927936⟩, ⟨(-690592644548521 : ℚ) / 1152921504606846976, (-680162961428753 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step30_accepted : step30.check = true := by
  apply step30.check_of_parts ABCFlow.N0ReturnTrace.Q2.step30_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

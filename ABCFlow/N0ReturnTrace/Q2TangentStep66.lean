/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState67
import ABCFlow.N0ReturnData.Q2TangentState66
import ABCFlow.N0ReturnTrace.Q2Step66

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step66 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step66
  inputBox := box66
  outputBox := box67
  tubeBox := ![![⟨(31559474296479 : ℚ) / 72057594037927936, (562965252929207 : ℚ) / 1152921504606846976⟩, ⟨(-540369547675095 : ℚ) / 1152921504606846976, (-486313166440903 : ℚ) / 1152921504606846976⟩, ⟨(323560530249593 : ℚ) / 1152921504606846976, (192831688606887 : ℚ) / 576460752303423488⟩], ![⟨(166060152113597 : ℚ) / 72057594037927936, (3008422604484789 : ℚ) / 1152921504606846976⟩, ⟨(-1631892530601781 : ℚ) / 576460752303423488, (-2919606142293037 : ℚ) / 1152921504606846976⟩, ⟨(2116478069538423 : ℚ) / 1152921504606846976, (2446363400884453 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step66_accepted : step66.check = true := by
  apply step66.check_of_parts ABCFlow.N0ReturnTrace.Q2.step66_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

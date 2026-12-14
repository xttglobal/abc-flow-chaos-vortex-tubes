/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState20
import ABCFlow.N0ReturnData.Q1TangentState19
import ABCFlow.N0ReturnTrace.Q1Step19

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step19 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step19
  inputBox := box19
  outputBox := box20
  tubeBox := ![![⟨(2201592278247 : ℚ) / 1152921504606846976, (1251965810681 : ℚ) / 576460752303423488⟩, ⟨(-358574844967 : ℚ) / 1152921504606846976, (-314863451441 : ℚ) / 1152921504606846976⟩, ⟨(2429827134767 : ℚ) / 1152921504606846976, (2662988646995 : ℚ) / 1152921504606846976⟩], ![⟨(-42519804643893 : ℚ) / 576460752303423488, (-72081388570913 : ℚ) / 1152921504606846976⟩, ⟨(-513751884957397 : ℚ) / 1152921504606846976, (-121503871699651 : ℚ) / 288230376151711744⟩, ⟨(-479375255483381 : ℚ) / 1152921504606846976, (-452154799431767 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step19_accepted : step19.check = true := by
  apply step19.check_of_parts ABCFlow.N0ReturnTrace.Q1.step19_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1

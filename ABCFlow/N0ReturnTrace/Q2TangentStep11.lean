/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState12
import ABCFlow.N0ReturnData.Q2TangentState11
import ABCFlow.N0ReturnTrace.Q2Step11

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step11 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step11
  inputBox := box11
  outputBox := box12
  tubeBox := ![![⟨(384165752973 : ℚ) / 1152921504606846976, (147392859317 : ℚ) / 288230376151711744⟩, ⟨(-154000842889 : ℚ) / 144115188075855872, (-529248088683 : ℚ) / 576460752303423488⟩, ⟨(1408192034811 : ℚ) / 1152921504606846976, (1466621592305 : ℚ) / 1152921504606846976⟩], ![⟨(-58867130113297 : ℚ) / 288230376151711744, (-104681503601391 : ℚ) / 576460752303423488⟩, ⟨(-298108188869897 : ℚ) / 1152921504606846976, (-269270119304201 : ℚ) / 1152921504606846976⟩, ⟨(-8124452619567 : ℚ) / 36028797018963968, (-28898308800357 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step11_accepted : step11.check = true := by
  apply step11.check_of_parts ABCFlow.N0ReturnTrace.Q2.step11_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

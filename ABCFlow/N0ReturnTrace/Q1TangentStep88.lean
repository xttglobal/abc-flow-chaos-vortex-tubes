/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState89
import ABCFlow.N0ReturnData.Q1TangentState88
import ABCFlow.N0ReturnTrace.Q1Step88

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step88 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step88
  inputBox := box88
  outputBox := box89
  tubeBox := ![![⟨(-13808599289407 : ℚ) / 576460752303423488, (1491858902499 : ℚ) / 1152921504606846976⟩, ⟨(-632979290526347 : ℚ) / 1152921504606846976, (-554961576910803 : ℚ) / 1152921504606846976⟩, ⟨(-678632528523579 : ℚ) / 1152921504606846976, (-604319305348965 : ℚ) / 1152921504606846976⟩], ![⟨(-10466115201287 : ℚ) / 72057594037927936, (-68035432639579 : ℚ) / 1152921504606846976⟩, ⟨(-2337953993545691 : ℚ) / 1152921504606846976, (-2055079010602165 : ℚ) / 1152921504606846976⟩, ⟨(-1149537891192813 : ℚ) / 576460752303423488, (-503916872134161 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step88_accepted : step88.check = true := by
  apply step88.check_of_parts ABCFlow.N0ReturnTrace.Q1.step88_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1

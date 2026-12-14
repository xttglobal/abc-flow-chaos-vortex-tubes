/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState26
import ABCFlow.N0ReturnData.Q1TangentState25
import ABCFlow.N0ReturnTrace.Q1Step25

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step25 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step25
  inputBox := box25
  outputBox := box26
  tubeBox := ![![⟨(4680688690195 : ℚ) / 1152921504606846976, (5316234119123 : ℚ) / 1152921504606846976⟩, ⟨(-476342549275 : ℚ) / 576460752303423488, (-731775481937 : ℚ) / 1152921504606846976⟩, ⟨(134264517137 : ℚ) / 36028797018963968, (593196526031 : ℚ) / 144115188075855872⟩], ![⟨(-6800477702879 : ℚ) / 288230376151711744, (-19103034764613 : ℚ) / 1152921504606846976⟩, ⟨(-335277096643589 : ℚ) / 576460752303423488, (-645241305907313 : ℚ) / 1152921504606846976⟩, ⟨(-312539572336253 : ℚ) / 576460752303423488, (-150542609749949 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step25_accepted : step25.check = true := by
  apply step25.check_of_parts ABCFlow.N0ReturnTrace.Q1.step25_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState109
import ABCFlow.Leg2Data.Q1TangentState108
import ABCFlow.Leg2Trace.Q1Step108

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step108 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step108
  inputBox := box108
  outputBox := box109
  tubeBox := ![![⟨(-20587843999413 : ℚ) / 1152921504606846976, (854822481863 : ℚ) / 1152921504606846976⟩, ⟨(-391260501032835 : ℚ) / 1152921504606846976, (-333613407007105 : ℚ) / 1152921504606846976⟩, ⟨(-55441894044789 : ℚ) / 144115188075855872, (-96590135636829 : ℚ) / 288230376151711744⟩], ![⟨(16858621302745 : ℚ) / 576460752303423488, (14755116783509 : ℚ) / 144115188075855872⟩, ⟨(-380998686607015 : ℚ) / 288230376151711744, (-1289180412326073 : ℚ) / 1152921504606846976⟩, ⟨(-52536519883615 : ℚ) / 36028797018963968, (-1460908425300533 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step108_accepted : step108.check = true := by
  apply step108.check_of_parts ABCFlow.Leg2Trace.Q1.step108_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1

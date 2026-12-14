/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState113
import ABCFlow.Leg8Data.Q1TangentState112
import ABCFlow.Leg8Trace.Q1Step112

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step112 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step112
  inputBox := box112
  outputBox := box113
  tubeBox := ![![⟨(53063765447459 : ℚ) / 1152921504606846976, (72621422941617 : ℚ) / 1152921504606846976⟩, ⟨(-257307673843751 : ℚ) / 1152921504606846976, (-211300330676813 : ℚ) / 1152921504606846976⟩, ⟨(-21821707344999 : ℚ) / 72057594037927936, (-39555664931419 : ℚ) / 144115188075855872⟩], ![⟨(9129318175247 : ℚ) / 36028797018963968, (22706494273029 : ℚ) / 72057594037927936⟩, ⟨(-862093168789321 : ℚ) / 1152921504606846976, (-86137766398729 : ℚ) / 144115188075855872⟩, ⟨(-299606658612741 : ℚ) / 288230376151711744, (-272791584294555 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step112_accepted : step112.check = true := by
  apply step112.check_of_parts ABCFlow.Leg8Trace.Q1.step112_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1

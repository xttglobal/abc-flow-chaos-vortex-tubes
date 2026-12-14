/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState52
import ABCFlow.Leg8Data.Q1TangentState51
import ABCFlow.Leg8Trace.Q1Step51

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step51 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step51
  inputBox := box51
  outputBox := box52
  tubeBox := ![![⟨(224932165786015 : ℚ) / 1152921504606846976, (262998924750069 : ℚ) / 1152921504606846976⟩, ⟨(-206386733664849 : ℚ) / 1152921504606846976, (-172823652053309 : ℚ) / 1152921504606846976⟩, ⟨(164849548006257 : ℚ) / 1152921504606846976, (194597988367467 : ℚ) / 1152921504606846976⟩], ![⟨(283307432188645 : ℚ) / 288230376151711744, (83386847447709 : ℚ) / 72057594037927936⟩, ⟨(-765384050469951 : ℚ) / 576460752303423488, (-42752276700865 : ℚ) / 36028797018963968⟩, ⟨(63930261977361 : ℚ) / 144115188075855872, (707698692964881 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step51_accepted : step51.check = true := by
  apply step51.check_of_parts ABCFlow.Leg8Trace.Q1.step51_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1

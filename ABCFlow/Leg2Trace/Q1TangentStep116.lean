/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState117
import ABCFlow.Leg2Data.Q1TangentState116
import ABCFlow.Leg2Trace.Q1Step116

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step116 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step116
  inputBox := box116
  outputBox := box117
  tubeBox := ![![⟨(13975935885273 : ℚ) / 144115188075855872, (134428677644125 : ℚ) / 1152921504606846976⟩, ⟨(-5406945033611 : ℚ) / 72057594037927936, (-49983615363187 : ℚ) / 1152921504606846976⟩, ⟨(-259839671480541 : ℚ) / 1152921504606846976, (-253386648582247 : ℚ) / 1152921504606846976⟩], ![⟨(8680930289955 : ℚ) / 18014398509481984, (662897140382307 : ℚ) / 1152921504606846976⟩, ⟨(-272459755810257 : ℚ) / 1152921504606846976, (-103256786641209 : ℚ) / 1152921504606846976⟩, ⟨(-1108622094845253 : ℚ) / 1152921504606846976, (-131327294489725 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step116_accepted : step116.check = true := by
  apply step116.check_of_parts ABCFlow.Leg2Trace.Q1.step116_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState128
import ABCFlow.Leg8Data.Q1TangentState127
import ABCFlow.Leg8Trace.Q1Step127

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step127 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step127
  inputBox := box127
  outputBox := box128
  tubeBox := ![![⟨(642633380526769 : ℚ) / 1152921504606846976, (10314306264487 : ℚ) / 18014398509481984⟩, ⟨(124407371762971 : ℚ) / 288230376151711744, (512782203443409 : ℚ) / 1152921504606846976⟩, ⟨(-740398071435527 : ℚ) / 1152921504606846976, (-721822086143779 : ℚ) / 1152921504606846976⟩], ![⟨(2637202487187603 : ℚ) / 1152921504606846976, (2741465992668621 : ℚ) / 1152921504606846976⟩, ⟨(2142732389966275 : ℚ) / 1152921504606846976, (2231650373193569 : ℚ) / 1152921504606846976⟩, ⟨(-3089893552132445 : ℚ) / 1152921504606846976, (-2977589010852123 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step127_accepted : step127.check = true := by
  apply step127.check_of_parts ABCFlow.Leg8Trace.Q1.step127_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState103
import ABCFlow.Leg3Data.Q1TangentState102
import ABCFlow.Leg3Trace.Q1Step102

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step102 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step102
  inputBox := box102
  outputBox := box103
  tubeBox := ![![⟨(-160081723335183 : ℚ) / 1152921504606846976, (-33337114512983 : ℚ) / 288230376151711744⟩, ⟨(-793367120619555 : ℚ) / 1152921504606846976, (-704255258354807 : ℚ) / 1152921504606846976⟩, ⟨(-852124851377879 : ℚ) / 1152921504606846976, (-761016299071083 : ℚ) / 1152921504606846976⟩], ![⟨(-548292300266647 : ℚ) / 1152921504606846976, (-429753228041415 : ℚ) / 1152921504606846976⟩, ⟨(-3233887215076105 : ℚ) / 1152921504606846976, (-44651105956625 : ℚ) / 18014398509481984⟩, ⟨(-420940734246509 : ℚ) / 144115188075855872, (-373636339308097 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step102_accepted : step102.check = true := by
  apply step102.check_of_parts ABCFlow.Leg3Trace.Q1.step102_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1

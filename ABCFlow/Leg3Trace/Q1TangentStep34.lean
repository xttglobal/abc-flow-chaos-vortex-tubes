/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState35
import ABCFlow.Leg3Data.Q1TangentState34
import ABCFlow.Leg3Trace.Q1Step34

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step34 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step34
  inputBox := box34
  outputBox := box35
  tubeBox := ![![⟨(6781378340091 : ℚ) / 576460752303423488, (3915534850781 : ℚ) / 288230376151711744⟩, ⟨(-6888886988453 : ℚ) / 1152921504606846976, (-2790856235183 : ℚ) / 576460752303423488⟩, ⟨(9894705871303 : ℚ) / 1152921504606846976, (11227101981511 : ℚ) / 1152921504606846976⟩], ![⟨(53767210925267 : ℚ) / 1152921504606846976, (67880810822397 : ℚ) / 1152921504606846976⟩, ⟨(-793683564914847 : ℚ) / 1152921504606846976, (-786065706568149 : ℚ) / 1152921504606846976⟩, ⟨(-683093288234037 : ℚ) / 1152921504606846976, (-41971076351589 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step34_accepted : step34.check = true := by
  apply step34.check_of_parts ABCFlow.Leg3Trace.Q1.step34_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1

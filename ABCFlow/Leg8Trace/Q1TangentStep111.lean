/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState112
import ABCFlow.Leg8Data.Q1TangentState111
import ABCFlow.Leg8Trace.Q1Step111

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step111 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step111
  inputBox := box111
  outputBox := box112
  tubeBox := ![![⟨(17556575902519 : ℚ) / 576460752303423488, (27574472041901 : ℚ) / 576460752303423488⟩, ⟨(-150211793209389 : ℚ) / 576460752303423488, (-250846849862701 : ℚ) / 1152921504606846976⟩, ⟨(-47369751097189 : ℚ) / 144115188075855872, (-338696973278081 : ℚ) / 1152921504606846976⟩], ![⟨(231558242222659 : ℚ) / 1152921504606846976, (302130262003213 : ℚ) / 1152921504606846976⟩, ⟨(-508181530297435 : ℚ) / 576460752303423488, (-416475036677437 : ℚ) / 576460752303423488⟩, ⟨(-1286241204384573 : ℚ) / 1152921504606846976, (-288146259602453 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step111_accepted : step111.check = true := by
  apply step111.check_of_parts ABCFlow.Leg8Trace.Q1.step111_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1

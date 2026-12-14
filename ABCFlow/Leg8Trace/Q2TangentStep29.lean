/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState30
import ABCFlow.Leg8Data.Q2TangentState29
import ABCFlow.Leg8Trace.Q2Step29

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step29 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step29
  inputBox := box29
  outputBox := box30
  tubeBox := ![![⟨(8326162596127 : ℚ) / 1152921504606846976, (2380335012737 : ℚ) / 288230376151711744⟩, ⟨(-1384900749371 : ℚ) / 576460752303423488, (-2172044195439 : ℚ) / 1152921504606846976⟩, ⟨(6841682929561 : ℚ) / 1152921504606846976, (7617780428673 : ℚ) / 1152921504606846976⟩], ![⟨(528706828521 : ℚ) / 144115188075855872, (6414347290543 : ℚ) / 576460752303423488⟩, ⟨(-376507325029439 : ℚ) / 576460752303423488, (-183439511296629 : ℚ) / 288230376151711744⟩, ⟨(-344564480035691 : ℚ) / 576460752303423488, (-84377591470161 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step29_accepted : step29.check = true := by
  apply step29.check_of_parts ABCFlow.Leg8Trace.Q2.step29_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState34
import ABCFlow.Leg8Data.Q1TangentState33
import ABCFlow.Leg8Trace.Q1Step33

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step33 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step33
  inputBox := box33
  outputBox := box34
  tubeBox := ![![⟨(14389132408049 : ℚ) / 1152921504606846976, (8291265526413 : ℚ) / 576460752303423488⟩, ⟨(-3399656721057 : ℚ) / 576460752303423488, (-5480573827583 : ℚ) / 1152921504606846976⟩, ⟨(5355972877059 : ℚ) / 576460752303423488, (6049025485407 : ℚ) / 576460752303423488⟩], ![⟨(42565543646591 : ℚ) / 1152921504606846976, (13788304505927 : ℚ) / 288230376151711744⟩, ⟨(-795887390246587 : ℚ) / 1152921504606846976, (-392825863364421 : ℚ) / 576460752303423488⟩, ⟨(-695175704039285 : ℚ) / 1152921504606846976, (-688684268744867 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step33_accepted : step33.check = true := by
  apply step33.check_of_parts ABCFlow.Leg8Trace.Q1.step33_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1

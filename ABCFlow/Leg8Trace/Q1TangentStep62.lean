/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState63
import ABCFlow.Leg8Data.Q1TangentState62
import ABCFlow.Leg8Trace.Q1Step62

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step62 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step62
  inputBox := box62
  outputBox := box63
  tubeBox := ![![⟨(22880796378123 : ℚ) / 36028797018963968, (93310186825471 : ℚ) / 144115188075855872⟩, ⟨(-87693466436215 : ℚ) / 144115188075855872, (-679686885604667 : ℚ) / 1152921504606846976⟩, ⟨(276907400492335 : ℚ) / 576460752303423488, (569638029160573 : ℚ) / 1152921504606846976⟩], ![⟨(3754736064669621 : ℚ) / 1152921504606846976, (3836494120050585 : ℚ) / 1152921504606846976⟩, ⟨(-2009357650705677 : ℚ) / 576460752303423488, (-3911657600163485 : ℚ) / 1152921504606846976⟩, ⟨(3075787135863907 : ℚ) / 1152921504606846976, (1583104046485057 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step62_accepted : step62.check = true := by
  apply step62.check_of_parts ABCFlow.Leg8Trace.Q1.step62_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState86
import ABCFlow.Leg3Data.Q3TangentState85
import ABCFlow.Leg3Trace.Q3Step85

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step85 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step85
  inputBox := box85
  outputBox := box86
  tubeBox := ![![⟨(2846238346339 : ℚ) / 72057594037927936, (62554468225441 : ℚ) / 1152921504606846976⟩, ⟨(-371042114882551 : ℚ) / 1152921504606846976, (-81785892132201 : ℚ) / 288230376151711744⟩, ⟨(-416872346405535 : ℚ) / 1152921504606846976, (-371183107331639 : ℚ) / 1152921504606846976⟩], ![⟨(108099604785959 : ℚ) / 1152921504606846976, (90961179732739 : ℚ) / 576460752303423488⟩, ⟨(-25148267022101 : ℚ) / 18014398509481984, (-358424984831311 : ℚ) / 288230376151711744⟩, ⟨(-1550189370443853 : ℚ) / 1152921504606846976, (-1347968493919693 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step85_accepted : step85.check = true := by
  apply step85.check_of_parts ABCFlow.Leg3Trace.Q3.step85_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3

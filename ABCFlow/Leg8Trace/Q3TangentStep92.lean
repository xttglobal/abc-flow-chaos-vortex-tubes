/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState93
import ABCFlow.Leg8Data.Q3TangentState92
import ABCFlow.Leg8Trace.Q3Step92

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step92 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step92
  inputBox := box92
  outputBox := box93
  tubeBox := ![![⟨(-170284895772141 : ℚ) / 1152921504606846976, (-65645842980397 : ℚ) / 576460752303423488⟩, ⟨(-66594462329169 : ℚ) / 72057594037927936, (-959080083825335 : ℚ) / 1152921504606846976⟩, ⟨(-1100480617598699 : ℚ) / 1152921504606846976, (-996943028516359 : ℚ) / 1152921504606846976⟩], ![⟨(-605412935869647 : ℚ) / 1152921504606846976, (-241458024578207 : ℚ) / 576460752303423488⟩, ⟨(-3664442147318199 : ℚ) / 1152921504606846976, (-3290648777135671 : ℚ) / 1152921504606846976⟩, ⟨(-452411453273761 : ℚ) / 144115188075855872, (-3245108042998413 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step92_accepted : step92.check = true := by
  apply step92.check_of_parts ABCFlow.Leg8Trace.Q3.step92_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3

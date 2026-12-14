/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState92
import ABCFlow.Leg4Data.Q1TangentState91
import ABCFlow.Leg4Trace.Q1Step91

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step91 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step91
  inputBox := box91
  outputBox := box92
  tubeBox := ![![⟨(-30466062548905 : ℚ) / 576460752303423488, (-14872252329169 : ℚ) / 576460752303423488⟩, ⟨(-740122152934049 : ℚ) / 1152921504606846976, (-650780637239901 : ℚ) / 1152921504606846976⟩, ⟨(-779289575313207 : ℚ) / 1152921504606846976, (-694674704495111 : ℚ) / 1152921504606846976⟩], ![⟨(-130158860695257 : ℚ) / 576460752303423488, (-39820822853649 : ℚ) / 288230376151711744⟩, ⟨(-1300548520095503 : ℚ) / 576460752303423488, (-2283927909167509 : ℚ) / 1152921504606846976⟩, ⟨(-160699778841039 : ℚ) / 72057594037927936, (-2258839839368031 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step91_accepted : step91.check = true := by
  apply step91.check_of_parts ABCFlow.Leg4Trace.Q1.step91_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1

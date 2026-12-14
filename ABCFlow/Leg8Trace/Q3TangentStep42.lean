/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState43
import ABCFlow.Leg8Data.Q3TangentState42
import ABCFlow.Leg8Trace.Q3Step42

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step42 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step42
  inputBox := box42
  outputBox := box43
  tubeBox := ![![⟨(54503474420167 : ℚ) / 1152921504606846976, (15919755078009 : ℚ) / 288230376151711744⟩, ⟨(-39845416264145 : ℚ) / 1152921504606846976, (-32995484218291 : ℚ) / 1152921504606846976⟩, ⟨(2328911202623 : ℚ) / 72057594037927936, (43679218005433 : ℚ) / 1152921504606846976⟩], ![⟨(254169921645953 : ℚ) / 1152921504606846976, (151113175498449 : ℚ) / 576460752303423488⟩, ⟨(-423177220543425 : ℚ) / 576460752303423488, (-831245980991577 : ℚ) / 1152921504606846976⟩, ⟨(-447281649745733 : ℚ) / 1152921504606846976, (-48393841952753 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step42_accepted : step42.check = true := by
  apply step42.check_of_parts ABCFlow.Leg8Trace.Q3.step42_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3

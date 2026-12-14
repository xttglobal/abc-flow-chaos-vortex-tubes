/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState76
import ABCFlow.Leg8Data.Q2TangentState75
import ABCFlow.Leg8Trace.Q2Step75

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step75 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step75
  inputBox := box75
  outputBox := box76
  tubeBox := ![![⟨(101301581531247 : ℚ) / 576460752303423488, (226626251406579 : ℚ) / 1152921504606846976⟩, ⟨(-242799940882349 : ℚ) / 1152921504606846976, (-226956497695945 : ℚ) / 1152921504606846976⟩, ⟨(-13058430085973 : ℚ) / 144115188075855872, (-63764540399781 : ℚ) / 1152921504606846976⟩], ![⟨(6047391982215 : ℚ) / 9007199254740992, (456519111691453 : ℚ) / 576460752303423488⟩, ⟨(-609066840957913 : ℚ) / 576460752303423488, (-1097539991837735 : ℚ) / 1152921504606846976⟩, ⟨(-14993364467273 : ℚ) / 576460752303423488, (155368449043407 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step75_accepted : step75.check = true := by
  apply step75.check_of_parts ABCFlow.Leg8Trace.Q2.step75_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2

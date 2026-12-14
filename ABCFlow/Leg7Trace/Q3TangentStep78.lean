/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState79
import ABCFlow.Leg7Data.Q3TangentState78
import ABCFlow.Leg7Trace.Q3Step78

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step78 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step78
  inputBox := box78
  outputBox := box79
  tubeBox := ![![⟨(22746486869371 : ℚ) / 144115188075855872, (200935735251331 : ℚ) / 1152921504606846976⟩, ⟨(-15262548511061 : ℚ) / 72057594037927936, (-239270199195537 : ℚ) / 1152921504606846976⟩, ⟨(-23041745776627 : ℚ) / 144115188075855872, (-72662518119437 : ℚ) / 576460752303423488⟩], ![⟨(666753072149505 : ℚ) / 1152921504606846976, (780520538807229 : ℚ) / 1152921504606846976⟩, ⟨(-597508644518861 : ℚ) / 576460752303423488, (-1122542427269591 : ℚ) / 1152921504606846976⟩, ⟨(-23022969986319 : ℚ) / 72057594037927936, (-95342261241221 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step78_accepted : step78.check = true := by
  apply step78.check_of_parts ABCFlow.Leg7Trace.Q3.step78_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3

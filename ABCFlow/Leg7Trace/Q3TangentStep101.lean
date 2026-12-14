/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState102
import ABCFlow.Leg7Data.Q3TangentState101
import ABCFlow.Leg7Trace.Q3Step101

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step101 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step101
  inputBox := box101
  outputBox := box102
  tubeBox := ![![⟨(-129913033020275 : ℚ) / 576460752303423488, (-231419063995253 : ℚ) / 1152921504606846976⟩, ⟨(-1223154834947095 : ℚ) / 1152921504606846976, (-278337423000951 : ℚ) / 288230376151711744⟩, ⟨(-1296188268101627 : ℚ) / 1152921504606846976, (-1188285486348459 : ℚ) / 1152921504606846976⟩], ![⟨(-833023136052489 : ℚ) / 1152921504606846976, (-356286144737807 : ℚ) / 576460752303423488⟩, ⟨(-2193673090516301 : ℚ) / 576460752303423488, (-1985625948740819 : ℚ) / 576460752303423488⟩, ⟨(-4512409222231933 : ℚ) / 1152921504606846976, (-2053825465602933 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step101_accepted : step101.check = true := by
  apply step101.check_of_parts ABCFlow.Leg7Trace.Q3.step101_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3

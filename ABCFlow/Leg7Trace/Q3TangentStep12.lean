/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState13
import ABCFlow.Leg7Data.Q3TangentState12
import ABCFlow.Leg7Trace.Q3Step12

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step12 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step12
  inputBox := box12
  outputBox := box13
  tubeBox := ![![⟨(293812437961 : ℚ) / 576460752303423488, (199060226623 : ℚ) / 288230376151711744⟩, ⟨(-556633313953 : ℚ) / 576460752303423488, (-473392250569 : ℚ) / 576460752303423488⟩, ⟨(182254265283 : ℚ) / 144115188075855872, (1529458761139 : ℚ) / 1152921504606846976⟩], ![⟨(-208872315077985 : ℚ) / 1152921504606846976, (-184082949490969 : ℚ) / 1152921504606846976⟩, ⟨(-323856959304005 : ℚ) / 1152921504606846976, (-295384786679141 : ℚ) / 1152921504606846976⟩, ⟨(-74446035978327 : ℚ) / 288230376151711744, (-268988124326253 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step12_accepted : step12.check = true := by
  apply step12.check_of_parts ABCFlow.Leg7Trace.Q3.step12_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3

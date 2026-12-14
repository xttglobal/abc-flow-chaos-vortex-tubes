/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState79
import ABCFlow.Leg7Data.Q0TangentState78
import ABCFlow.Leg7Trace.Q0Step78

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step78 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step78
  inputBox := box78
  outputBox := box79
  tubeBox := ![![⟨(45253664845157 : ℚ) / 288230376151711744, (6244774777083 : ℚ) / 36028797018963968⟩, ⟨(-30426388697591 : ℚ) / 144115188075855872, (-238677544802729 : ℚ) / 1152921504606846976⟩, ⟨(-92437776566539 : ℚ) / 576460752303423488, (-146034294548035 : ℚ) / 1152921504606846976⟩], ![⟨(81712914738335 : ℚ) / 144115188075855872, (765677228679027 : ℚ) / 1152921504606846976⟩, ⟨(-294572940438135 : ℚ) / 288230376151711744, (-276785518958777 : ℚ) / 288230376151711744⟩, ⟨(-181429462829961 : ℚ) / 576460752303423488, (-187873924892791 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step78_accepted : step78.check = true := by
  apply step78.check_of_parts ABCFlow.Leg7Trace.Q0.step78_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

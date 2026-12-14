/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState124
import ABCFlow.Leg7Data.Q2TangentState123
import ABCFlow.Leg7Trace.Q2Step123

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step123 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step123
  inputBox := box123
  outputBox := box124
  tubeBox := ![![⟨(5254910203063 : ℚ) / 18014398509481984, (402322780538035 : ℚ) / 1152921504606846976⟩, ⟨(5320460013407 : ℚ) / 36028797018963968, (121331898883429 : ℚ) / 576460752303423488⟩, ⟨(-498799097427497 : ℚ) / 1152921504606846976, (-217324909887071 : ℚ) / 576460752303423488⟩], ![⟨(1444613393869931 : ℚ) / 1152921504606846976, (1750578061764637 : ℚ) / 1152921504606846976⟩, ⟨(834075974202303 : ℚ) / 1152921504606846976, (1160840135984827 : ℚ) / 1152921504606846976⟩, ⟨(-531554186115973 : ℚ) / 288230376151711744, (-902788511880453 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step123_accepted : step123.check = true := by
  apply step123.check_of_parts ABCFlow.Leg7Trace.Q2.step123_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

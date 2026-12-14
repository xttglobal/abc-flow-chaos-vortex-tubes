/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState37
import ABCFlow.Leg7Data.Q2TangentState36
import ABCFlow.Leg7Trace.Q2Step36

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step36 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step36
  inputBox := box36
  outputBox := box37
  tubeBox := ![![⟨(10094140109275 : ℚ) / 576460752303423488, (2918838250327 : ℚ) / 144115188075855872⟩, ⟨(-11092919475099 : ℚ) / 1152921504606846976, (-9065936335871 : ℚ) / 1152921504606846976⟩, ⟨(222476349421 : ℚ) / 18014398509481984, (16248109830549 : ℚ) / 1152921504606846976⟩], ![⟨(79304362665617 : ℚ) / 1152921504606846976, (48497989975109 : ℚ) / 576460752303423488⟩, ⟨(-109529629285071 : ℚ) / 144115188075855872, (-434497308311113 : ℚ) / 576460752303423488⟩, ⟨(-739607547937369 : ℚ) / 1152921504606846976, (-360899712579017 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step36_accepted : step36.check = true := by
  apply step36.check_of_parts ABCFlow.Leg7Trace.Q2.step36_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

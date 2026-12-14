/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState34
import ABCFlow.Leg7Data.Q0TangentState33
import ABCFlow.Leg7Trace.Q0Step33

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step33 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step33
  inputBox := box33
  outputBox := box34
  tubeBox := ![![⟨(6609397586075 : ℚ) / 576460752303423488, (15205542546483 : ℚ) / 1152921504606846976⟩, ⟨(-1502317805907 : ℚ) / 288230376151711744, (-2423876367771 : ℚ) / 576460752303423488⟩, ⟨(4927589859645 : ℚ) / 576460752303423488, (5551349079367 : ℚ) / 576460752303423488⟩], ![⟨(4886758717605 : ℚ) / 144115188075855872, (50933670772215 : ℚ) / 1152921504606846976⟩, ⟨(-427862492400243 : ℚ) / 576460752303423488, (-420899097235199 : ℚ) / 576460752303423488⟩, ⟨(-759291751073089 : ℚ) / 1152921504606846976, (-377835100761781 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step33_accepted : step33.check = true := by
  apply step33.check_of_parts ABCFlow.Leg7Trace.Q0.step33_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState129
import ABCFlow.Leg7Data.Q3TangentState128
import ABCFlow.Leg7Trace.Q3Step128

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step128 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step128
  inputBox := box128
  outputBox := box129
  tubeBox := ![![⟨(337632503766747 : ℚ) / 576460752303423488, (174210765538539 : ℚ) / 288230376151711744⟩, ⟨(261298767213239 : ℚ) / 576460752303423488, (270623305904175 : ℚ) / 576460752303423488⟩, ⟨(-780561022759057 : ℚ) / 1152921504606846976, (-378761018300823 : ℚ) / 576460752303423488⟩], ![⟨(724823053693559 : ℚ) / 288230376151711744, (758926764187913 : ℚ) / 288230376151711744⟩, ⟨(2347962081159831 : ℚ) / 1152921504606846976, (1231988121571419 : ℚ) / 576460752303423488⟩, ⟨(-1705844378309321 : ℚ) / 576460752303423488, (-1632050644322207 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step128_accepted : step128.check = true := by
  apply step128.check_of_parts ABCFlow.Leg7Trace.Q3.step128_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3

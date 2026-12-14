/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState118
import ABCFlow.Leg7Data.Q1TangentState117
import ABCFlow.Leg7Trace.Q1Step117

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step117 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step117
  inputBox := box117
  outputBox := box118
  tubeBox := ![![⟨(33070706199187 : ℚ) / 288230376151711744, (160359027525973 : ℚ) / 1152921504606846976⟩, ⟨(-55948048094997 : ℚ) / 576460752303423488, (-66585430346171 : ℚ) / 1152921504606846976⟩, ⟨(-313990337683485 : ℚ) / 1152921504606846976, (-305837802293259 : ℚ) / 1152921504606846976⟩], ![⟨(301950590201101 : ℚ) / 576460752303423488, (727715665219295 : ℚ) / 1152921504606846976⟩, ⟨(-10593713229021 : ℚ) / 36028797018963968, (-72501550494631 : ℚ) / 576460752303423488⟩, ⟨(-1220476532843889 : ℚ) / 1152921504606846976, (-1153934613233179 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step117_accepted : step117.check = true := by
  apply step117.check_of_parts ABCFlow.Leg7Trace.Q1.step117_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1

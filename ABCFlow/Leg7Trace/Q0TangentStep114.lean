/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState115
import ABCFlow.Leg7Data.Q0TangentState114
import ABCFlow.Leg7Trace.Q0Step114

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step114 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step114
  inputBox := box114
  outputBox := box115
  tubeBox := ![![⟨(37041052043309 : ℚ) / 576460752303423488, (95241812809921 : ℚ) / 1152921504606846976⟩, ⟨(-230558072829415 : ℚ) / 1152921504606846976, (-184234728067113 : ℚ) / 1152921504606846976⟩, ⟨(-343819783013903 : ℚ) / 1152921504606846976, (-316081284932643 : ℚ) / 1152921504606846976⟩], ![⟨(385729657723881 : ℚ) / 1152921504606846976, (235390810005609 : ℚ) / 576460752303423488⟩, ⟨(-797921970441697 : ℚ) / 1152921504606846976, (-612110637204413 : ℚ) / 1152921504606846976⟩, ⟨(-1242112984338231 : ℚ) / 1152921504606846976, (-573387026454673 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step114_accepted : step114.check = true := by
  apply step114.check_of_parts ABCFlow.Leg7Trace.Q0.step114_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

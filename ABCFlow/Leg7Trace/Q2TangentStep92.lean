/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState93
import ABCFlow.Leg7Data.Q2TangentState92
import ABCFlow.Leg7Trace.Q2Step92

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step92 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step92
  inputBox := box92
  outputBox := box93
  tubeBox := ![![⟨(-140894799327653 : ℚ) / 1152921504606846976, (-99808889480539 : ℚ) / 1152921504606846976⟩, ⟨(-31906896457647 : ℚ) / 36028797018963968, (-227246487613783 : ℚ) / 288230376151711744⟩, ⟨(-529823041632513 : ℚ) / 576460752303423488, (-237907376221823 : ℚ) / 288230376151711744⟩], ![⟨(-272958323058711 : ℚ) / 576460752303423488, (-412071194389965 : ℚ) / 1152921504606846976⟩, ⟨(-1837739437828505 : ℚ) / 576460752303423488, (-3263906407733867 : ℚ) / 1152921504606846976⟩, ⟨(-904621799415115 : ℚ) / 288230376151711744, (-3209634679444083 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step92_accepted : step92.check = true := by
  apply step92.check_of_parts ABCFlow.Leg7Trace.Q2.step92_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

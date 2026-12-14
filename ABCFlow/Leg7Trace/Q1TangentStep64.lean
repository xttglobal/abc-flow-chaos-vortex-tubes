/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState65
import ABCFlow.Leg7Data.Q1TangentState64
import ABCFlow.Leg7Trace.Q1Step64

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step64 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step64
  inputBox := box64
  outputBox := box65
  tubeBox := ![![⟨(746557752823291 : ℚ) / 1152921504606846976, (780511309499271 : ℚ) / 1152921504606846976⟩, ⟨(-733186412107513 : ℚ) / 1152921504606846976, (-707825803341819 : ℚ) / 1152921504606846976⟩, ⟨(17273493156023 : ℚ) / 36028797018963968, (294855239716289 : ℚ) / 576460752303423488⟩], ![⟨(1970759343919927 : ℚ) / 576460752303423488, (4155438630023409 : ℚ) / 1152921504606846976⟩, ⟨(-4356438488198467 : ℚ) / 1152921504606846976, (-4179236509828889 : ℚ) / 1152921504606846976⟩, ⟨(1626299974981229 : ℚ) / 576460752303423488, (3422623075088765 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step64_accepted : step64.check = true := by
  apply step64.check_of_parts ABCFlow.Leg7Trace.Q1.step64_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1

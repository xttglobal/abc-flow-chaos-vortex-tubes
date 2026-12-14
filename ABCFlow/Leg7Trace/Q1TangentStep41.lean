/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState42
import ABCFlow.Leg7Data.Q1TangentState41
import ABCFlow.Leg7Trace.Q1Step41

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step41 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step41
  inputBox := box41
  outputBox := box42
  tubeBox := ![![⟨(21192870353083 : ℚ) / 576460752303423488, (24702549078671 : ℚ) / 576460752303423488⟩, ⟨(-29131605998371 : ℚ) / 1152921504606846976, (-3011726460185 : ℚ) / 144115188075855872⟩, ⟨(28725342932561 : ℚ) / 1152921504606846976, (33483092122545 : ℚ) / 1152921504606846976⟩], ![⟨(198223352921067 : ℚ) / 1152921504606846976, (236176499201939 : ℚ) / 1152921504606846976⟩, ⟨(-894888156274635 : ℚ) / 1152921504606846976, (-221765346566751 : ℚ) / 288230376151711744⟩, ⟨(-592651872420659 : ℚ) / 1152921504606846976, (-135771443683933 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step41_accepted : step41.check = true := by
  apply step41.check_of_parts ABCFlow.Leg7Trace.Q1.step41_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1

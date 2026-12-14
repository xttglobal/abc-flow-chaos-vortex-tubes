/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState59
import ABCFlow.Leg7Data.Q3TangentState58
import ABCFlow.Leg7Trace.Q3Step58

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step58 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step58
  inputBox := box58
  outputBox := box59
  tubeBox := ![![⟨(561599135831245 : ℚ) / 1152921504606846976, (314799578114403 : ℚ) / 576460752303423488⟩, ⟨(-138125688458785 : ℚ) / 288230376151711744, (-121118903185263 : ℚ) / 288230376151711744⟩, ⟨(26906682363587 : ℚ) / 72057594037927936, (242450470062433 : ℚ) / 576460752303423488⟩], ![⟨(376746114214039 : ℚ) / 144115188075855872, (3393663268934523 : ℚ) / 1152921504606846976⟩, ⟨(-864310327430181 : ℚ) / 288230376151711744, (-192688147542679 : ℚ) / 72057594037927936⟩, ⟨(2251209302967159 : ℚ) / 1152921504606846976, (652168081580371 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step58_accepted : step58.check = true := by
  apply step58.check_of_parts ABCFlow.Leg7Trace.Q3.step58_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3

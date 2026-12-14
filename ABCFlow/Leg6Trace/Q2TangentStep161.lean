/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState162
import ABCFlow.Leg6Data.Q2TangentState161
import ABCFlow.Leg6Trace.Q2Step161

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step161 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step161
  inputBox := box161
  outputBox := box162
  tubeBox := ![![⟨(309949904628989 : ℚ) / 1152921504606846976, (353569113008417 : ℚ) / 1152921504606846976⟩, ⟨(384244309436205 : ℚ) / 288230376151711744, (1706680431152071 : ℚ) / 1152921504606846976⟩, ⟨(821830208194415 : ℚ) / 576460752303423488, (906890155509253 : ℚ) / 576460752303423488⟩], ![⟨(-359999045410709 : ℚ) / 576460752303423488, (-286586148598069 : ℚ) / 576460752303423488⟩, ⟨(-269780002249221 : ℚ) / 72057594037927936, (-3839333829012279 : ℚ) / 1152921504606846976⟩, ⟨(-4326733619954725 : ℚ) / 1152921504606846976, (-963121911517989 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step161_accepted : step161.check = true := by
  apply step161.check_of_parts ABCFlow.Leg6Trace.Q2.step161_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2

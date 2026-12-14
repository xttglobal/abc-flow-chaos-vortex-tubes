/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState121
import ABCFlow.Leg7Data.Q3TangentState120
import ABCFlow.Leg7Trace.Q3Step120

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step120 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step120
  inputBox := box120
  outputBox := box121
  tubeBox := ![![⟨(26472009825375 : ℚ) / 144115188075855872, (254134403927487 : ℚ) / 1152921504606846976⟩, ⟨(6647114443221 : ℚ) / 576460752303423488, (33469766549097 : ℚ) / 576460752303423488⟩, ⟨(-368776517140575 : ℚ) / 1152921504606846976, (-335520414945865 : ℚ) / 1152921504606846976⟩], ![⟨(928362371731049 : ℚ) / 1152921504606846976, (1123086713697233 : ℚ) / 1152921504606846976⟩, ⟨(43495311775679 : ℚ) / 288230376151711744, (409903684681001 : ℚ) / 1152921504606846976⟩, ⟨(-1523434571211029 : ℚ) / 1152921504606846976, (-167953969620089 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step120_accepted : step120.check = true := by
  apply step120.check_of_parts ABCFlow.Leg7Trace.Q3.step120_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3

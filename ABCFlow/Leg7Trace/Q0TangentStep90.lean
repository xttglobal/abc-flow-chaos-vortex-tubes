/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState91
import ABCFlow.Leg7Data.Q0TangentState90
import ABCFlow.Leg7Trace.Q0Step90

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step90 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step90
  inputBox := box90
  outputBox := box91
  tubeBox := ![![⟨(-63955839175047 : ℚ) / 1152921504606846976, (-13803741412865 : ℚ) / 576460752303423488⟩, ⟨(-808395142548713 : ℚ) / 1152921504606846976, (-177549723206129 : ℚ) / 288230376151711744⟩, ⟨(-855099714725551 : ℚ) / 1152921504606846976, (-190486204657449 : ℚ) / 288230376151711744⟩], ![⟨(-18492744104843 : ℚ) / 72057594037927936, (-88150626906881 : ℚ) / 576460752303423488⟩, ⟨(-2911058766545533 : ℚ) / 1152921504606846976, (-2557420597027401 : ℚ) / 1152921504606846976⟩, ⟨(-2859167915583635 : ℚ) / 1152921504606846976, (-2509275669560279 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step90_accepted : step90.check = true := by
  apply step90.check_of_parts ABCFlow.Leg7Trace.Q0.step90_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

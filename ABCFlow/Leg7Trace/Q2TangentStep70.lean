/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState71
import ABCFlow.Leg7Data.Q2TangentState70
import ABCFlow.Leg7Trace.Q2Step70

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step70 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step70
  inputBox := box70
  outputBox := box71
  tubeBox := ![![⟨(408229508723933 : ℚ) / 1152921504606846976, (117226158134947 : ℚ) / 288230376151711744⟩, ⟨(-113685933782147 : ℚ) / 288230376151711744, (-198541007452901 : ℚ) / 576460752303423488⟩, ⟨(89250365980929 : ℚ) / 576460752303423488, (123682043482225 : ℚ) / 576460752303423488⟩], ![⟨(993213029714015 : ℚ) / 576460752303423488, (146518087947097 : ℚ) / 72057594037927936⟩, ⟨(-2637648525482161 : ℚ) / 1152921504606846976, (-2278479764282327 : ℚ) / 1152921504606846976⟩, ⟨(1373713188744295 : ℚ) / 1152921504606846976, (1731480193073087 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step70_accepted : step70.check = true := by
  apply step70.check_of_parts ABCFlow.Leg7Trace.Q2.step70_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

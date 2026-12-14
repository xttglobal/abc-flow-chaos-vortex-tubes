/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState62
import ABCFlow.Leg7Data.Q0TangentState61
import ABCFlow.Leg7Trace.Q0Step61

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step61 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step61
  inputBox := box61
  outputBox := box62
  tubeBox := ![![⟨(182541341110179 : ℚ) / 288230376151711744, (783827523612753 : ℚ) / 1152921504606846976⟩, ⟨(-89922137458029 : ℚ) / 144115188075855872, (-82662685259183 : ℚ) / 144115188075855872⟩, ⟨(562520287397159 : ℚ) / 1152921504606846976, (604357041621171 : ℚ) / 1152921504606846976⟩], ![⟨(3890974234992501 : ℚ) / 1152921504606846976, (2094191498828935 : ℚ) / 576460752303423488⟩, ⟨(-1052661016381 : ℚ) / 281474976710656, (-3994523208710209 : ℚ) / 1152921504606846976⟩, ⟨(3111311118309621 : ℚ) / 1152921504606846976, (850278824573385 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step61_accepted : step61.check = true := by
  apply step61.check_of_parts ABCFlow.Leg7Trace.Q0.step61_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

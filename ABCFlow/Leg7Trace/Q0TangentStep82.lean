/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState83
import ABCFlow.Leg7Data.Q0TangentState82
import ABCFlow.Leg7Trace.Q0Step82

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step82 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step82
  inputBox := box82
  outputBox := box83
  tubeBox := ![![⟨(127570133550577 : ℚ) / 1152921504606846976, (142210639075009 : ℚ) / 1152921504606846976⟩, ⟨(-307248592138343 : ℚ) / 1152921504606846976, (-17574729670199 : ℚ) / 72057594037927936⟩, ⟨(-169174387644017 : ℚ) / 576460752303423488, (-296803010341861 : ℚ) / 1152921504606846976⟩], ![⟨(95699105861801 : ℚ) / 288230376151711744, (455678670563293 : ℚ) / 1152921504606846976⟩, ⟨(-155961942394531 : ℚ) / 144115188075855872, (-73139628489313 : ℚ) / 72057594037927936⟩, ⟨(-61278567112095 : ℚ) / 72057594037927936, (-812548173269211 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step82_accepted : step82.check = true := by
  apply step82.check_of_parts ABCFlow.Leg7Trace.Q0.step82_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

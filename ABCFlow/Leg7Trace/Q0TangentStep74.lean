/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState75
import ABCFlow.Leg7Data.Q0TangentState74
import ABCFlow.Leg7Trace.Q0Step74

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step74 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step74
  inputBox := box74
  outputBox := box75
  tubeBox := ![![⟨(257991622870159 : ℚ) / 1152921504606846976, (293445006781407 : ℚ) / 1152921504606846976⟩, ⟨(-73927322642875 : ℚ) / 288230376151711744, (-265492209490249 : ℚ) / 1152921504606846976⟩, ⟨(-29093655140667 : ℚ) / 1152921504606846976, (10642918889529 : ℚ) / 576460752303423488⟩], ![⟨(1101217269866785 : ℚ) / 1152921504606846976, (81995036452385 : ℚ) / 72057594037927936⟩, ⟨(-1615030380816379 : ℚ) / 1152921504606846976, (-88192562078385 : ℚ) / 72057594037927936⟩, ⟨(170871081890417 : ℚ) / 576460752303423488, (294929661923783 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step74_accepted : step74.check = true := by
  apply step74.check_of_parts ABCFlow.Leg7Trace.Q0.step74_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

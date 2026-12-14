/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState60
import ABCFlow.Leg7Data.Q2TangentState59
import ABCFlow.Leg7Trace.Q2Step59

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step59 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step59
  inputBox := box59
  outputBox := box60
  tubeBox := ![![⟨(156272695821487 : ℚ) / 288230376151711744, (693505641382965 : ℚ) / 1152921504606846976⟩, ⟨(-308842031152151 : ℚ) / 576460752303423488, (-34331608931981 : ℚ) / 72057594037927936⟩, ⟨(120232100325471 : ℚ) / 288230376151711744, (33474844178313 : ℚ) / 72057594037927936⟩], ![⟨(837327526858283 : ℚ) / 288230376151711744, (29147756913229 : ℚ) / 9007199254740992⟩, ⟨(-949626439619069 : ℚ) / 288230376151711744, (-427766390048455 : ℚ) / 144115188075855872⟩, ⟨(2574452790689617 : ℚ) / 1152921504606846976, (2933938158097441 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step59_accepted : step59.check = true := by
  apply step59.check_of_parts ABCFlow.Leg7Trace.Q2.step59_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

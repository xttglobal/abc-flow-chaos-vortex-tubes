/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState11
import ABCFlow.Leg7Data.Q0TangentState10
import ABCFlow.Leg7Trace.Q0Step10

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step10 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step10
  inputBox := box10
  outputBox := box11
  tubeBox := ![![⟨(21727392863 : ℚ) / 144115188075855872, (380961060259 : ℚ) / 1152921504606846976⟩, ⟨(-180434559381 : ℚ) / 144115188075855872, (-1269831844959 : ℚ) / 1152921504606846976⟩, ⟨(679508989115 : ℚ) / 576460752303423488, (701811985421 : ℚ) / 576460752303423488⟩], ![⟨(-258464348205607 : ℚ) / 1152921504606846976, (-232473153960235 : ℚ) / 1152921504606846976⟩, ⟨(-268094418059603 : ℚ) / 1152921504606846976, (-236763998768461 : ℚ) / 1152921504606846976⟩, ⟨(-240331696526685 : ℚ) / 1152921504606846976, (-105652523913125 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step10_accepted : step10.check = true := by
  apply step10.check_of_parts ABCFlow.Leg7Trace.Q0.step10_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

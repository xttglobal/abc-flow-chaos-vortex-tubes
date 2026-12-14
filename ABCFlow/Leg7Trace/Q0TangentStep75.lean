/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState76
import ABCFlow.Leg7Data.Q0TangentState75
import ABCFlow.Leg7Trace.Q0Step75

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step75 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step75
  inputBox := box75
  outputBox := box76
  tubeBox := ![![⟨(234004003355833 : ℚ) / 1152921504606846976, (264110683210665 : ℚ) / 1152921504606846976⟩, ⟨(-68321187944457 : ℚ) / 288230376151711744, (-249952452532209 : ℚ) / 1152921504606846976⟩, ⟨(-35484086088367 : ℚ) / 576460752303423488, (-24558796563005 : ℚ) / 1152921504606846976⟩], ![⟨(960620573427729 : ℚ) / 1152921504606846976, (1140347500725755 : ℚ) / 1152921504606846976⟩, ⟨(-1457409989148315 : ℚ) / 1152921504606846976, (-1290669428450803 : ℚ) / 1152921504606846976⟩, ⟨(145140819913981 : ℚ) / 1152921504606846976, (46111057506297 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step75_accepted : step75.check = true := by
  apply step75.check_of_parts ABCFlow.Leg7Trace.Q0.step75_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

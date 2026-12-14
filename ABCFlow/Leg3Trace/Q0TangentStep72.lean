/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState73
import ABCFlow.Leg3Data.Q0TangentState72
import ABCFlow.Leg3Trace.Q0Step72

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step72 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step72
  inputBox := box72
  outputBox := box73
  tubeBox := ![![⟨(221773979045473 : ℚ) / 1152921504606846976, (253649144432629 : ℚ) / 1152921504606846976⟩, ⟨(-7839108056019 : ℚ) / 36028797018963968, (-222084570706663 : ℚ) / 1152921504606846976⟩, ⟨(12885619561209 : ℚ) / 1152921504606846976, (55226784392697 : ℚ) / 1152921504606846976⟩], ![⟨(1137727809434019 : ℚ) / 1152921504606846976, (339032607914885 : ℚ) / 288230376151711744⟩, ⟨(-12642325826335 : ℚ) / 9007199254740992, (-1400917445761585 : ℚ) / 1152921504606846976⟩, ⟨(127234664093681 : ℚ) / 288230376151711744, (754770888030019 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step72_accepted : step72.check = true := by
  apply step72.check_of_parts ABCFlow.Leg3Trace.Q0.step72_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0

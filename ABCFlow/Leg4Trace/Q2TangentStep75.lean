/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState76
import ABCFlow.Leg4Data.Q2TangentState75
import ABCFlow.Leg4Trace.Q2Step75

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step75 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step75
  inputBox := box75
  outputBox := box76
  tubeBox := ![![⟨(201977484190045 : ℚ) / 1152921504606846976, (28569114660619 : ℚ) / 144115188075855872⟩, ⟨(-236636175616643 : ℚ) / 1152921504606846976, (-215229779031455 : ℚ) / 1152921504606846976⟩, ⟨(-11780851834525 : ℚ) / 288230376151711744, (-3369421524653 : ℚ) / 576460752303423488⟩], ![⟨(213949969226351 : ℚ) / 288230376151711744, (1017236419056051 : ℚ) / 1152921504606846976⟩, ⟨(-1276310857386871 : ℚ) / 1152921504606846976, (-1122888654446473 : ℚ) / 1152921504606846976⟩, ⟨(192773808957793 : ℚ) / 1152921504606846976, (391466436723205 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step75_accepted : step75.check = true := by
  apply step75.check_of_parts ABCFlow.Leg4Trace.Q2.step75_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2

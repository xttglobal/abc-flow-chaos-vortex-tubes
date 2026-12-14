/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState94
import ABCFlow.Leg6Data.Q2TangentState93
import ABCFlow.Leg6Trace.Q2Step93

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step93 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step93
  inputBox := box93
  outputBox := box94
  tubeBox := ![![⟨(-22795667577015 : ℚ) / 1152921504606846976, (-20398897293849 : ℚ) / 1152921504606846976⟩, ⟨(-58569019946805 : ℚ) / 1152921504606846976, (-1778667734893 : ℚ) / 36028797018963968⟩, ⟨(-38826265902561 : ℚ) / 576460752303423488, (-75263343428071 : ℚ) / 1152921504606846976⟩], ![⟨(50672226782047 : ℚ) / 1152921504606846976, (8061703730471 : ℚ) / 144115188075855872⟩, ⟨(-1060896822172433 : ℚ) / 1152921504606846976, (-522752750532797 : ℚ) / 576460752303423488⟩, ⟨(-951654583460131 : ℚ) / 1152921504606846976, (-941684186607567 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step93_accepted : step93.check = true := by
  apply step93.check_of_parts ABCFlow.Leg6Trace.Q2.step93_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2

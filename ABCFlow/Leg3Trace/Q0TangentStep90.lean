/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState91
import ABCFlow.Leg3Data.Q0TangentState90
import ABCFlow.Leg3Trace.Q0Step90

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step90 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step90
  inputBox := box90
  outputBox := box91
  tubeBox := ![![⟨(-38213241743611 : ℚ) / 576460752303423488, (-46277672066927 : ℚ) / 1152921504606846976⟩, ⟨(-702119874046171 : ℚ) / 1152921504606846976, (-77502640561907 : ℚ) / 144115188075855872⟩, ⟨(-367756663584673 : ℚ) / 576460752303423488, (-657337675530251 : ℚ) / 1152921504606846976⟩], ![⟨(-358399229811243 : ℚ) / 1152921504606846976, (-61539580489505 : ℚ) / 288230376151711744⟩, ⟨(-2880790599228855 : ℚ) / 1152921504606846976, (-1271530583797651 : ℚ) / 576460752303423488⟩, ⟨(-709032650464683 : ℚ) / 288230376151711744, (-2502741462049131 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step90_accepted : step90.check = true := by
  apply step90.check_of_parts ABCFlow.Leg3Trace.Q0.step90_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0

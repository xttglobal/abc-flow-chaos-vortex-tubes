/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState49
import ABCFlow.Leg7Data.Q0TangentState48
import ABCFlow.Leg7Trace.Q0Step48

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step48 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step48
  inputBox := box48
  outputBox := box49
  tubeBox := ![![⟨(126190898880209 : ℚ) / 1152921504606846976, (18496403821879 : ℚ) / 144115188075855872⟩, ⟨(-106455082399547 : ℚ) / 1152921504606846976, (-88604309075287 : ℚ) / 1152921504606846976⟩, ⟨(88729766394045 : ℚ) / 1152921504606846976, (105076179296327 : ℚ) / 1152921504606846976⟩], ![⟨(160580288785999 : ℚ) / 288230376151711744, (760452409259529 : ℚ) / 1152921504606846976⟩, ⟨(-1144077248803331 : ℚ) / 1152921504606846976, (-1069241165435229 : ℚ) / 1152921504606846976⟩, ⟨(-28958597174889 : ℚ) / 576460752303423488, (33929516351877 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step48_accepted : step48.check = true := by
  apply step48.check_of_parts ABCFlow.Leg7Trace.Q0.step48_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

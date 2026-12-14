/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState27
import ABCFlow.Leg3Data.Q0TangentState26
import ABCFlow.Leg3Trace.Q0Step26

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step26 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step26
  inputBox := box26
  outputBox := box27
  tubeBox := ![![⟨(4605136915011 : ℚ) / 1152921504606846976, (5238726508411 : ℚ) / 1152921504606846976⟩, ⟨(-1075369286421 : ℚ) / 1152921504606846976, (-826216870371 : ℚ) / 1152921504606846976⟩, ⟨(256878320671 : ℚ) / 72057594037927936, (2273390342695 : ℚ) / 576460752303423488⟩], ![⟨(-19893340222381 : ℚ) / 1152921504606846976, (-6044431418461 : ℚ) / 576460752303423488⟩, ⟨(-346093208837943 : ℚ) / 576460752303423488, (-334103981805263 : ℚ) / 576460752303423488⟩, ⟨(-160978865603883 : ℚ) / 288230376151711744, (-622758838716141 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step26_accepted : step26.check = true := by
  apply step26.check_of_parts ABCFlow.Leg3Trace.Q0.step26_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0

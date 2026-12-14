/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState97
import ABCFlow.Leg3Data.Q0TangentState96
import ABCFlow.Leg3Trace.Q0Step96

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step96 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step96
  inputBox := box96
  outputBox := box97
  tubeBox := ![![⟨(-55931276211435 : ℚ) / 288230376151711744, (-102040403165119 : ℚ) / 576460752303423488⟩, ⟨(-67529979163367 : ℚ) / 72057594037927936, (-1033700405485043 : ℚ) / 1152921504606846976⟩, ⟨(-1121850317320159 : ℚ) / 1152921504606846976, (-535198132864537 : ℚ) / 576460752303423488⟩], ![⟨(-860692405264315 : ℚ) / 1152921504606846976, (-793138977849701 : ℚ) / 1152921504606846976⟩, ⟨(-136619431001851 : ℚ) / 36028797018963968, (-4164007403941293 : ℚ) / 1152921504606846976⟩, ⟨(-4407459748478641 : ℚ) / 1152921504606846976, (-2086686701647283 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step96_accepted : step96.check = true := by
  apply step96.check_of_parts ABCFlow.Leg3Trace.Q0.step96_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0

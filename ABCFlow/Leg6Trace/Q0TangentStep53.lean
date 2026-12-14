/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState54
import ABCFlow.Leg6Data.Q0TangentState53
import ABCFlow.Leg6Trace.Q0Step53

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step53 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step53
  inputBox := box53
  outputBox := box54
  tubeBox := ![![⟨(-18931602610471 : ℚ) / 1152921504606846976, (-1655640427909 : ℚ) / 144115188075855872⟩, ⟨(-24097969141587 : ℚ) / 576460752303423488, (-21230939960193 : ℚ) / 576460752303423488⟩, ⟨(33069678135 : ℚ) / 1125899906842624, (38732581018477 : ℚ) / 1152921504606846976⟩], ![⟨(-36357708424451 : ℚ) / 576460752303423488, (-4660959786629 : ℚ) / 288230376151711744⟩, ⟨(-198078454058271 : ℚ) / 576460752303423488, (-81168689873949 : ℚ) / 288230376151711744⟩, ⟨(539297942553195 : ℚ) / 1152921504606846976, (570728416509865 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step53_accepted : step53.check = true := by
  apply step53.check_of_parts ABCFlow.Leg6Trace.Q0.step53_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

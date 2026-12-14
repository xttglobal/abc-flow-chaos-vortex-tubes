/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState27
import ABCFlow.Leg2Data.Q0TangentState26
import ABCFlow.Leg2Trace.Q0Step26

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step26 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step26
  inputBox := box26
  outputBox := box27
  tubeBox := ![![⟨(4946543713521 : ℚ) / 1152921504606846976, (5627060848479 : ℚ) / 1152921504606846976⟩, ⟨(-288537122717 : ℚ) / 288230376151711744, (-221639485157 : ℚ) / 288230376151711744⟩, ⟨(4415548420783 : ℚ) / 1152921504606846976, (4884608674577 : ℚ) / 1152921504606846976⟩], ![⟨(-9731272793433 : ℚ) / 576460752303423488, (-2900491886973 : ℚ) / 288230376151711744⟩, ⟨(-173081485292997 : ℚ) / 288230376151711744, (-668320095292297 : ℚ) / 1152921504606846976⟩, ⟨(-643512956140111 : ℚ) / 1152921504606846976, (-622391981717495 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step26_accepted : step26.check = true := by
  apply step26.check_of_parts ABCFlow.Leg2Trace.Q0.step26_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0

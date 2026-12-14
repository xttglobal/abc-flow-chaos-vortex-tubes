/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState54
import ABCFlow.Leg8Data.Q0TangentState53
import ABCFlow.Leg8Trace.Q0Step53

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step53 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step53
  inputBox := box53
  outputBox := box54
  tubeBox := ![![⟨(306415343555571 : ℚ) / 1152921504606846976, (44495365360083 : ℚ) / 144115188075855872⟩, ⟨(-290774979788039 : ℚ) / 1152921504606846976, (-61351506716893 : ℚ) / 288230376151711744⟩, ⟨(228736610144827 : ℚ) / 1152921504606846976, (267975664275941 : ℚ) / 1152921504606846976⟩], ![⟨(388419170014305 : ℚ) / 288230376151711744, (1815631976761135 : ℚ) / 1152921504606846976⟩, ⟨(-486175878202775 : ℚ) / 288230376151711744, (-1715509362880349 : ℚ) / 1152921504606846976⟩, ⟨(923380720233211 : ℚ) / 1152921504606846976, (293277591123115 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step53_accepted : step53.check = true := by
  apply step53.check_of_parts ABCFlow.Leg8Trace.Q0.step53_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0

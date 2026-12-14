/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState54
import ABCFlow.Leg3Data.Q0TangentState53
import ABCFlow.Leg3Trace.Q0Step53

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step53 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step53
  inputBox := box53
  outputBox := box54
  tubeBox := ![![⟨(62841632091997 : ℚ) / 288230376151711744, (292030506126629 : ℚ) / 1152921504606846976⟩, ⟨(-119430662817093 : ℚ) / 576460752303423488, (-201599671883873 : ℚ) / 1152921504606846976⟩, ⟨(94020481713487 : ℚ) / 576460752303423488, (220311593350565 : ℚ) / 1152921504606846976⟩], ![⟨(1533273023006559 : ℚ) / 1152921504606846976, (1791871592649611 : ℚ) / 1152921504606846976⟩, ⟨(-1920047979084239 : ℚ) / 1152921504606846976, (-846836809276955 : ℚ) / 576460752303423488⟩, ⟨(914912844689121 : ℚ) / 1152921504606846976, (1161804241903935 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step53_accepted : step53.check = true := by
  apply step53.check_of_parts ABCFlow.Leg3Trace.Q0.step53_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0

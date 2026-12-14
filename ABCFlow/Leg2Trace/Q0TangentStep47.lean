/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState48
import ABCFlow.Leg2Data.Q0TangentState47
import ABCFlow.Leg2Trace.Q0Step47

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step47 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step47
  inputBox := box47
  outputBox := box48
  tubeBox := ![![⟨(26311372480565 : ℚ) / 288230376151711744, (123406040437263 : ℚ) / 1152921504606846976⟩, ⟨(-88821755699061 : ℚ) / 1152921504606846976, (-36950982491249 : ℚ) / 576460752303423488⟩, ⟨(580795480703 : ℚ) / 9007199254740992, (43996383405009 : ℚ) / 576460752303423488⟩], ![⟨(588681687733381 : ℚ) / 1152921504606846976, (696915579029577 : ℚ) / 1152921504606846976⟩, ⟨(-1044176141832361 : ℚ) / 1152921504606846976, (-487683955523449 : ℚ) / 576460752303423488⟩, ⟨(-42802064353929 : ℚ) / 1152921504606846976, (72537354337995 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step47_accepted : step47.check = true := by
  apply step47.check_of_parts ABCFlow.Leg2Trace.Q0.step47_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0

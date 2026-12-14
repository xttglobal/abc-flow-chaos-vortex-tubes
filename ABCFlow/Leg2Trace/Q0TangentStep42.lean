/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState43
import ABCFlow.Leg2Data.Q0TangentState42
import ABCFlow.Leg2Trace.Q0Step42

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step42 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step42
  inputBox := box42
  outputBox := box43
  tubeBox := ![![⟨(48030029411013 : ℚ) / 1152921504606846976, (56123507820703 : ℚ) / 1152921504606846976⟩, ⟨(-35236833115561 : ℚ) / 1152921504606846976, (-113981264261 : ℚ) / 4503599627370496⟩, ⟨(8219541860185 : ℚ) / 288230376151711744, (38550198371265 : ℚ) / 1152921504606846976⟩], ![⟨(253655066510853 : ℚ) / 1152921504606846976, (301652822068249 : ℚ) / 1152921504606846976⟩, ⟨(-418392536929577 : ℚ) / 576460752303423488, (-205390298127097 : ℚ) / 288230376151711744⟩, ⟨(-213347780251 : ℚ) / 562949953421312, (-47101766014839 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step42_accepted : step42.check = true := by
  apply step42.check_of_parts ABCFlow.Leg2Trace.Q0.step42_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0

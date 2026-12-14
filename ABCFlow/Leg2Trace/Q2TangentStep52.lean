/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState53
import ABCFlow.Leg2Data.Q2TangentState52
import ABCFlow.Leg2Trace.Q2Step52

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step52 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step52
  inputBox := box52
  outputBox := box53
  tubeBox := ![![⟨(231195753955521 : ℚ) / 1152921504606846976, (67388231912859 : ℚ) / 288230376151711744⟩, ⟨(-108132063410081 : ℚ) / 576460752303423488, (-181750354549357 : ℚ) / 1152921504606846976⟩, ⟨(171237519935461 : ℚ) / 1152921504606846976, (201454014535947 : ℚ) / 1152921504606846976⟩], ![⟨(167405003139275 : ℚ) / 144115188075855872, (785635721322519 : ℚ) / 576460752303423488⟩, ⟨(-215923353732317 : ℚ) / 144115188075855872, (-1530961929257907 : ℚ) / 1152921504606846976⟩, ⟨(179845669866619 : ℚ) / 288230376151711744, (942618073308467 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step52_accepted : step52.check = true := by
  apply step52.check_of_parts ABCFlow.Leg2Trace.Q2.step52_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2

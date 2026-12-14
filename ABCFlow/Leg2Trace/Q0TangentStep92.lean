/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState93
import ABCFlow.Leg2Data.Q0TangentState92
import ABCFlow.Leg2Trace.Q0Step92

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step92 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step92
  inputBox := box92
  outputBox := box93
  tubeBox := ![![⟨(-150883520283081 : ℚ) / 1152921504606846976, (-29289888938893 : ℚ) / 288230376151711744⟩, ⟨(-931390580460757 : ℚ) / 1152921504606846976, (-839264266501455 : ℚ) / 1152921504606846976⟩, ⟨(-240327312245257 : ℚ) / 288230376151711744, (-436060549636367 : ℚ) / 576460752303423488⟩], ![⟨(-601384715615201 : ℚ) / 1152921504606846976, (-482503403545963 : ℚ) / 1152921504606846976⟩, ⟨(-1802176558119997 : ℚ) / 576460752303423488, (-810113504871405 : ℚ) / 288230376151711744⟩, ⟨(-889635263933711 : ℚ) / 288230376151711744, (-1597933663766327 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step92_accepted : step92.check = true := by
  apply step92.check_of_parts ABCFlow.Leg2Trace.Q0.step92_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0

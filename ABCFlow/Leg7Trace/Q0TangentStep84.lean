/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState85
import ABCFlow.Leg7Data.Q0TangentState84
import ABCFlow.Leg7Trace.Q0Step84

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step84 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step84
  inputBox := box84
  outputBox := box85
  tubeBox := ![![⟨(48123023430467 : ℚ) / 576460752303423488, (28419003297247 : ℚ) / 288230376151711744⟩, ⟨(-189470717571141 : ℚ) / 576460752303423488, (-169339325679871 : ℚ) / 576460752303423488⟩, ⟨(-429915346674533 : ℚ) / 1152921504606846976, (-95346867424549 : ℚ) / 288230376151711744⟩], ![⟨(254133964060287 : ℚ) / 1152921504606846976, (81823821420893 : ℚ) / 288230376151711744⟩, ⟨(-366483672867309 : ℚ) / 288230376151711744, (-1331542381709213 : ℚ) / 1152921504606846976⟩, ⟨(-41440788044395 : ℚ) / 36028797018963968, (-1135697304166359 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step84_accepted : step84.check = true := by
  apply step84.check_of_parts ABCFlow.Leg7Trace.Q0.step84_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

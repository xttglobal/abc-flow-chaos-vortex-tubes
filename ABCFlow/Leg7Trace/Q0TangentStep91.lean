/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState92
import ABCFlow.Leg7Data.Q0TangentState91
import ABCFlow.Leg7Trace.Q0Step91

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step91 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step91
  inputBox := box91
  outputBox := box92
  tubeBox := ![![⟨(-101916881096683 : ℚ) / 1152921504606846976, (-978812776553 : ℚ) / 18014398509481984⟩, ⟨(-114066874564357 : ℚ) / 144115188075855872, (-805884080438273 : ℚ) / 1152921504606846976⟩, ⟨(-954674349099197 : ℚ) / 1152921504606846976, (-106621735379675 : ℚ) / 144115188075855872⟩], ![⟨(-417812113604361 : ℚ) / 1152921504606846976, (-4532356313743 : ℚ) / 18014398509481984⟩, ⟨(-1634425228012887 : ℚ) / 576460752303423488, (-2882630056582131 : ℚ) / 1152921504606846976⟩, ⟨(-3212637070286447 : ℚ) / 1152921504606846976, (-2831241584851055 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step91_accepted : step91.check = true := by
  apply step91.check_of_parts ABCFlow.Leg7Trace.Q0.step91_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

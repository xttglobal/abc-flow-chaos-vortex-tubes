/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState96
import ABCFlow.Leg8Data.Q2TangentState95
import ABCFlow.Leg8Trace.Q2Step95

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step95 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step95
  inputBox := box95
  outputBox := box96
  tubeBox := ![![⟨(-260554494192937 : ℚ) / 1152921504606846976, (-28674834421183 : ℚ) / 144115188075855872⟩, ⟨(-648017285376699 : ℚ) / 576460752303423488, (-303473579666881 : ℚ) / 288230376151711744⟩, ⟨(-1339637007752297 : ℚ) / 1152921504606846976, (-1254189314952995 : ℚ) / 1152921504606846976⟩], ![⟨(-858023029081375 : ℚ) / 1152921504606846976, (-382156576377943 : ℚ) / 576460752303423488⟩, ⟨(-2207463028026235 : ℚ) / 576460752303423488, (-4118399881819419 : ℚ) / 1152921504606846976⟩, ⟨(-2210977948721065 : ℚ) / 576460752303423488, (-2052983037484319 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step95_accepted : step95.check = true := by
  apply step95.check_of_parts ABCFlow.Leg8Trace.Q2.step95_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2

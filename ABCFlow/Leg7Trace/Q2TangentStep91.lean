/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState92
import ABCFlow.Leg7Data.Q2TangentState91
import ABCFlow.Leg7Trace.Q2Step91

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step91 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step91
  inputBox := box91
  outputBox := box92
  tubeBox := ![![⟨(-25336245746609 : ℚ) / 288230376151711744, (-31018461966107 : ℚ) / 576460752303423488⟩, ⟨(-456136367993941 : ℚ) / 576460752303423488, (-805529643637671 : ℚ) / 1152921504606846976⟩, ⟨(-954567967030289 : ℚ) / 1152921504606846976, (-852797556220447 : ℚ) / 1152921504606846976⟩], ![⟨(-13108176366511 : ℚ) / 36028797018963968, (-290335936473671 : ℚ) / 1152921504606846976⟩, ⟨(-3297715857163215 : ℚ) / 1152921504606846976, (-2907695993456293 : ℚ) / 1152921504606846976⟩, ⟨(-1621408043051959 : ℚ) / 576460752303423488, (-357225187397625 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step91_accepted : step91.check = true := by
  apply step91.check_of_parts ABCFlow.Leg7Trace.Q2.step91_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

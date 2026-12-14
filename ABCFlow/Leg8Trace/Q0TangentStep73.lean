/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState74
import ABCFlow.Leg8Data.Q0TangentState73
import ABCFlow.Leg8Trace.Q0Step73

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step73 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step73
  inputBox := box73
  outputBox := box74
  tubeBox := ![![⟨(243527868621261 : ℚ) / 1152921504606846976, (276748224670395 : ℚ) / 1152921504606846976⟩, ⟨(-278217390729201 : ℚ) / 1152921504606846976, (-249899495557473 : ℚ) / 1152921504606846976⟩, ⟨(-28307740779109 : ℚ) / 1152921504606846976, (9538648411883 : ℚ) / 576460752303423488⟩], ![⟨(250145395757367 : ℚ) / 288230376151711744, (148820234842817 : ℚ) / 144115188075855872⟩, ⟨(-1463745271747103 : ℚ) / 1152921504606846976, (-1279379320168581 : ℚ) / 1152921504606846976⟩, ⟨(4876289557721 : ℚ) / 18014398509481984, (536710434138781 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step73_accepted : step73.check = true := by
  apply step73.check_of_parts ABCFlow.Leg8Trace.Q0.step73_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0

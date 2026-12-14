/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState57
import ABCFlow.Leg2Data.Q2TangentState56
import ABCFlow.Leg2Trace.Q2Step56

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step56 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step56
  inputBox := box56
  outputBox := box57
  tubeBox := ![![⟨(206103961481305 : ℚ) / 576460752303423488, (467635179200711 : ℚ) / 1152921504606846976⟩, ⟨(-202079752025733 : ℚ) / 576460752303423488, (-87503264762519 : ℚ) / 288230376151711744⟩, ⟨(314826671056783 : ℚ) / 1152921504606846976, (89786581221389 : ℚ) / 288230376151711744⟩], ![⟨(2420764768853143 : ℚ) / 1152921504606846976, (1379228246147297 : ℚ) / 576460752303423488⟩, ⟨(-352910508807475 : ℚ) / 144115188075855872, (-1249485029246677 : ℚ) / 576460752303423488⟩, ⟨(876564336135677 : ℚ) / 576460752303423488, (2071016130368071 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step56_accepted : step56.check = true := by
  apply step56.check_of_parts ABCFlow.Leg2Trace.Q2.step56_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState57
import ABCFlow.Leg7Data.Q2TangentState56
import ABCFlow.Leg7Trace.Q2Step56

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step56 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step56
  inputBox := box56
  outputBox := box57
  tubeBox := ![![⟨(432945773141345 : ℚ) / 1152921504606846976, (496874835696139 : ℚ) / 1152921504606846976⟩, ⟨(-210633070979241 : ℚ) / 576460752303423488, (-360425316999253 : ℚ) / 1152921504606846976⟩, ⟨(163977957807843 : ℚ) / 576460752303423488, (379004335584621 : ℚ) / 1152921504606846976⟩], ![⟨(288248626622827 : ℚ) / 144115188075855872, (2660420229598349 : ℚ) / 1152921504606846976⟩, ⟨(-2743090545780231 : ℚ) / 1152921504606846976, (-2413544294865285 : ℚ) / 1152921504606846976⟩, ⟨(791438828446703 : ℚ) / 576460752303423488, (239478923344931 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step56_accepted : step56.check = true := by
  apply step56.check_of_parts ABCFlow.Leg7Trace.Q2.step56_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

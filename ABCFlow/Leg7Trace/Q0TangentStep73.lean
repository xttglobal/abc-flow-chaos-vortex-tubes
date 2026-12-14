/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState74
import ABCFlow.Leg7Data.Q0TangentState73
import ABCFlow.Leg7Trace.Q0Step73

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step73 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step73
  inputBox := box73
  outputBox := box74
  tubeBox := ![![⟨(286478338797075 : ℚ) / 1152921504606846976, (163976743043685 : ℚ) / 576460752303423488⟩, ⟨(-324840580497693 : ℚ) / 1152921504606846976, (-143731486907853 : ℚ) / 576460752303423488⟩, ⟨(15985401763859 : ℚ) / 1152921504606846976, (8863677334627 : ℚ) / 144115188075855872⟩], ![⟨(79240576758693 : ℚ) / 72057594037927936, (756607796670495 : ℚ) / 576460752303423488⟩, ⟨(-904328256144489 : ℚ) / 576460752303423488, (-782674566893539 : ℚ) / 576460752303423488⟩, ⟨(558328039553331 : ℚ) / 1152921504606846976, (833643456160015 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step73_accepted : step73.check = true := by
  apply step73.check_of_parts ABCFlow.Leg7Trace.Q0.step73_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

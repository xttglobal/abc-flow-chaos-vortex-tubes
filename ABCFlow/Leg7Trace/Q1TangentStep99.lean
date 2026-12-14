/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState100
import ABCFlow.Leg7Data.Q1TangentState99
import ABCFlow.Leg7Trace.Q1Step99

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step99 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step99
  inputBox := box99
  outputBox := box100
  tubeBox := ![![⟨(-142957953083065 : ℚ) / 576460752303423488, (-34323015660131 : ℚ) / 144115188075855872⟩, ⟨(-1354714504346521 : ℚ) / 1152921504606846976, (-161270637404857 : ℚ) / 144115188075855872⟩, ⟨(-708138227006109 : ℚ) / 576460752303423488, (-1358710974498859 : ℚ) / 1152921504606846976⟩], ![⟨(-946797442730787 : ℚ) / 1152921504606846976, (-110289742368711 : ℚ) / 144115188075855872⟩, ⟨(-4809857701544603 : ℚ) / 1152921504606846976, (-4552588741735865 : ℚ) / 1152921504606846976⟩, ⟨(-305073150719321 : ℚ) / 72057594037927936, (-4652860136465017 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step99_accepted : step99.check = true := by
  apply step99.check_of_parts ABCFlow.Leg7Trace.Q1.step99_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState120
import ABCFlow.Leg3Data.Q1TangentState119
import ABCFlow.Leg3Trace.Q1Step119

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step119 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step119
  inputBox := box119
  outputBox := box120
  tubeBox := ![![⟨(5220596523205 : ℚ) / 36028797018963968, (198761046018799 : ℚ) / 1152921504606846976⟩, ⟨(6319503234309 : ℚ) / 576460752303423488, (6690890936073 : ℚ) / 144115188075855872⟩, ⟨(-18083227455363 : ℚ) / 72057594037927936, (-264964249976659 : ℚ) / 1152921504606846976⟩], ![⟨(834689174041177 : ℚ) / 1152921504606846976, (62383449794973 : ℚ) / 72057594037927936⟩, ⟨(173388082897231 : ℚ) / 1152921504606846976, (94115680038599 : ℚ) / 288230376151711744⟩, ⟨(-42616270746391 : ℚ) / 36028797018963968, (-607339175538781 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step119_accepted : step119.check = true := by
  apply step119.check_of_parts ABCFlow.Leg3Trace.Q1.step119_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1

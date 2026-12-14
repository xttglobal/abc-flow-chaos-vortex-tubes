/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState102
import ABCFlow.Leg7Data.Q2TangentState101
import ABCFlow.Leg7Trace.Q2Step101

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step101 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step101
  inputBox := box101
  outputBox := box102
  tubeBox := ![![⟨(-129673445136997 : ℚ) / 576460752303423488, (-230917738083599 : ℚ) / 1152921504606846976⟩, ⟨(-305238022238935 : ℚ) / 288230376151711744, (-555583756819621 : ℚ) / 576460752303423488⟩, ⟨(-1293953576237493 : ℚ) / 1152921504606846976, (-1186043474490761 : ℚ) / 1152921504606846976⟩], ![⟨(-827061339014079 : ℚ) / 1152921504606846976, (-44191286531839 : ℚ) / 72057594037927936⟩, ⟨(-4359698340750253 : ℚ) / 1152921504606846976, (-3945550688146871 : ℚ) / 1152921504606846976⟩, ⟨(-4483668375811711 : ℚ) / 1152921504606846976, (-4080732644771595 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step101_accepted : step101.check = true := by
  apply step101.check_of_parts ABCFlow.Leg7Trace.Q2.step101_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

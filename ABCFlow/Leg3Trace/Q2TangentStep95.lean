/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState96
import ABCFlow.Leg3Data.Q2TangentState95
import ABCFlow.Leg3Trace.Q2Step95

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step95 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step95
  inputBox := box95
  outputBox := box96
  tubeBox := ![![⟨(-212287269617657 : ℚ) / 1152921504606846976, (-23304133654399 : ℚ) / 144115188075855872⟩, ⟨(-1064323011448821 : ℚ) / 1152921504606846976, (-124464602452385 : ℚ) / 144115188075855872⟩, ⟨(-549769484012353 : ℚ) / 576460752303423488, (-1028405800235433 : ℚ) / 1152921504606846976⟩], ![⟨(-838839030583081 : ℚ) / 1152921504606846976, (-745479483035935 : ℚ) / 1152921504606846976⟩, ⟨(-1086144664162897 : ℚ) / 288230376151711744, (-4048449544137597 : ℚ) / 1152921504606846976⟩, ⟨(-4350182201965913 : ℚ) / 1152921504606846976, (-4035660054801365 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step95_accepted : step95.check = true := by
  apply step95.check_of_parts ABCFlow.Leg3Trace.Q2.step95_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2

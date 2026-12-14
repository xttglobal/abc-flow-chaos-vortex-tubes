/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState122
import ABCFlow.Leg3Data.Q2TangentState121
import ABCFlow.Leg3Trace.Q2Step121

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step121 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step121
  inputBox := box121
  outputBox := box122
  tubeBox := ![![⟨(28415104905321 : ℚ) / 144115188075855872, (270162024221443 : ℚ) / 1152921504606846976⟩, ⟨(90644986818461 : ℚ) / 1152921504606846976, (17529815776343 : ℚ) / 144115188075855872⟩, ⟨(-350140653906699 : ℚ) / 1152921504606846976, (-77677998665713 : ℚ) / 288230376151711744⟩], ![⟨(1126127979172239 : ℚ) / 1152921504606846976, (84380324833309 : ℚ) / 72057594037927936⟩, ⟨(550109313264717 : ℚ) / 1152921504606846976, (801605241192031 : ℚ) / 1152921504606846976⟩, ⟨(-1698840847088355 : ℚ) / 1152921504606846976, (-1471526166396171 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step121_accepted : step121.check = true := by
  apply step121.check_of_parts ABCFlow.Leg3Trace.Q2.step121_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2

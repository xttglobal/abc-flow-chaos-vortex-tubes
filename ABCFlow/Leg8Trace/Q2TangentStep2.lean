/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState3
import ABCFlow.Leg8Trace.Q2TangentStep1
import ABCFlow.Leg8Trace.Q2Step2

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step2 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step2
  inputBox := box2
  outputBox := box3
  tubeBox := ![![⟨(-831860036247 : ℚ) / 1152921504606846976, (-397801826865 : ℚ) / 576460752303423488⟩, ⟨(-2119745211543 : ℚ) / 1152921504606846976, (-2020570884721 : ℚ) / 1152921504606846976⟩, ⟨(476453836783 : ℚ) / 1152921504606846976, (89756957781 : ℚ) / 144115188075855872⟩], ![⟨(-47344549181711 : ℚ) / 144115188075855872, (-376748297973195 : ℚ) / 1152921504606846976⟩, ⟨(9453118305865 : ℚ) / 288230376151711744, (86375565787471 : ℚ) / 1152921504606846976⟩, ⟨(-39617746901729 : ℚ) / 1152921504606846976, (-1591764727803 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step2_accepted : step2.check = true := by
  apply step2.check_of_parts ABCFlow.Leg8Trace.Q2.step2_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2

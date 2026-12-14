/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState17
import ABCFlow.Leg7Data.Q1TangentState16
import ABCFlow.Leg7Trace.Q1Step16

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step16 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step16
  inputBox := box16
  outputBox := box17
  tubeBox := ![![⟨(1444460944487 : ℚ) / 1152921504606846976, (209881824615 : ℚ) / 144115188075855872⟩, ⟨(-148839343793 : ℚ) / 288230376151711744, (-244899971937 : ℚ) / 576460752303423488⟩, ⟨(1862674441505 : ℚ) / 1152921504606846976, (2018286053383 : ℚ) / 1152921504606846976⟩], ![⟨(-31890567315773 : ℚ) / 288230376151711744, (-109958061406523 : ℚ) / 1152921504606846976⟩, ⟨(-109145574630825 : ℚ) / 288230376151711744, (-407699239375627 : ℚ) / 1152921504606846976⟩, ⟨(-411051568226495 : ℚ) / 1152921504606846976, (-382507604397663 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step16_accepted : step16.check = true := by
  apply step16.check_of_parts ABCFlow.Leg7Trace.Q1.step16_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState97
import ABCFlow.Leg3Data.Q2TangentState96
import ABCFlow.Leg3Trace.Q2Step96

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step96 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step96
  inputBox := box96
  outputBox := box97
  tubeBox := ![![⟨(-55997965704373 : ℚ) / 288230376151711744, (-102091463558907 : ℚ) / 576460752303423488⟩, ⟨(-1082451289578063 : ℚ) / 1152921504606846976, (-1035116548138113 : ℚ) / 1152921504606846976⟩, ⟨(-561884872247349 : ℚ) / 576460752303423488, (-535892357708423 : ℚ) / 576460752303423488⟩], ![⟨(-217354327057111 : ℚ) / 288230376151711744, (-800554949886083 : ℚ) / 1152921504606846976⟩, ⟨(-4415610881967615 : ℚ) / 1152921504606846976, (-525489295022187 : ℚ) / 144115188075855872⟩, ⟨(-2226017037321521 : ℚ) / 576460752303423488, (-2106993044734939 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step96_accepted : step96.check = true := by
  apply step96.check_of_parts ABCFlow.Leg3Trace.Q2.step96_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2

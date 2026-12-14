/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState19
import ABCFlow.Leg4Data.Q0TangentState18
import ABCFlow.Leg4Trace.Q0Step18

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step18 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step18
  inputBox := box18
  outputBox := box19
  tubeBox := ![![⟨(1570068300695 : ℚ) / 1152921504606846976, (1793949045803 : ℚ) / 1152921504606846976⟩, ⟨(-331194024325 : ℚ) / 1152921504606846976, (-277973839847 : ℚ) / 1152921504606846976⟩, ⟨(1806266092877 : ℚ) / 1152921504606846976, (1974918608025 : ℚ) / 1152921504606846976⟩], ![⟨(-49789992144569 : ℚ) / 576460752303423488, (-42695764550895 : ℚ) / 576460752303423488⟩, ⟨(-242917750020135 : ℚ) / 576460752303423488, (-114558462676917 : ℚ) / 288230376151711744⟩, ⟨(-227101017734533 : ℚ) / 576460752303423488, (-106686382522303 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step18_accepted : step18.check = true := by
  apply step18.check_of_parts ABCFlow.Leg4Trace.Q0.step18_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0

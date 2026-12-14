/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState66
import ABCFlow.Leg7Data.Q2TangentState65
import ABCFlow.Leg7Trace.Q2Step65

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step65 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step65
  inputBox := box65
  outputBox := box66
  tubeBox := ![![⟨(175203074767691 : ℚ) / 288230376151711744, (5874584000631 : ℚ) / 9007199254740992⟩, ⟨(-356388709705375 : ℚ) / 576460752303423488, (-334566689529075 : ℚ) / 576460752303423488⟩, ⟨(251887121572993 : ℚ) / 576460752303423488, (557410294901193 : ℚ) / 1152921504606846976⟩], ![⟨(1841826262215473 : ℚ) / 576460752303423488, (3993863765744739 : ℚ) / 1152921504606846976⟩, ⟨(-4228689133864323 : ℚ) / 1152921504606846976, (-3946911165440379 : ℚ) / 1152921504606846976⟩, ⟨(3027039535396613 : ℚ) / 1152921504606846976, (1646992067766499 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step65_accepted : step65.check = true := by
  apply step65.check_of_parts ABCFlow.Leg7Trace.Q2.step65_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

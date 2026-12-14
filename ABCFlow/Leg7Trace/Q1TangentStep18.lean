/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState19
import ABCFlow.Leg7Data.Q1TangentState18
import ABCFlow.Leg7Trace.Q1Step18

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step18 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step18
  inputBox := box18
  outputBox := box19
  tubeBox := ![![⟨(964722206317 : ℚ) / 576460752303423488, (2201582182155 : ℚ) / 1152921504606846976⟩, ⟨(-222104557889 : ℚ) / 576460752303423488, (-94306663817 : ℚ) / 288230376151711744⟩, ⟨(2196701875607 : ℚ) / 1152921504606846976, (600114581047 : ℚ) / 288230376151711744⟩], ![⟨(-48688106598153 : ℚ) / 576460752303423488, (-83122723528915 : ℚ) / 1152921504606846976⟩, ⟨(-247824779155433 : ℚ) / 576460752303423488, (-465801957547261 : ℚ) / 1152921504606846976⟩, ⟨(-468464724039663 : ℚ) / 1152921504606846976, (-439580260892685 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step18_accepted : step18.check = true := by
  apply step18.check_of_parts ABCFlow.Leg7Trace.Q1.step18_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1

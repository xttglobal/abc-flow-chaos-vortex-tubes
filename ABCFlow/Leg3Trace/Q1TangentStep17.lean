/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState18
import ABCFlow.Leg3Data.Q1TangentState17
import ABCFlow.Leg3Trace.Q1Step17

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step17 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step17
  inputBox := box17
  outputBox := box18
  tubeBox := ![![⟨(1451218682495 : ℚ) / 1152921504606846976, (208707608541 : ℚ) / 144115188075855872⟩, ⟨(-402583435427 : ℚ) / 1152921504606846976, (-163895564793 : ℚ) / 576460752303423488⟩, ⟨(1767373663827 : ℚ) / 1152921504606846976, (240675474793 : ℚ) / 144115188075855872⟩], ![⟨(-56317869560343 : ℚ) / 576460752303423488, (-96637313606297 : ℚ) / 1152921504606846976⟩, ⟨(-458570881989745 : ℚ) / 1152921504606846976, (-107798073765791 : ℚ) / 288230376151711744⟩, ⟨(-425468857451003 : ℚ) / 1152921504606846976, (-199034359230859 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step17_accepted : step17.check = true := by
  apply step17.check_of_parts ABCFlow.Leg3Trace.Q1.step17_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1

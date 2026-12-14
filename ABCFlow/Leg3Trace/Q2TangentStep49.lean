/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState50
import ABCFlow.Leg3Data.Q2TangentState49
import ABCFlow.Leg3Trace.Q2Step49

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step49 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step49
  inputBox := box49
  outputBox := box50
  tubeBox := ![![⟨(134480302458151 : ℚ) / 1152921504606846976, (157643314119507 : ℚ) / 1152921504606846976⟩, ⟨(-118711690849809 : ℚ) / 1152921504606846976, (-49499578276859 : ℚ) / 576460752303423488⟩, ⟨(48423141868931 : ℚ) / 576460752303423488, (28665315717649 : ℚ) / 288230376151711744⟩], ![⟨(202027664273337 : ℚ) / 288230376151711744, (954942745553353 : ℚ) / 1152921504606846976⟩, ⟨(-1225475047708343 : ℚ) / 1152921504606846976, (-559139935075553 : ℚ) / 576460752303423488⟩, ⟨(48029409157799 : ℚ) / 288230376151711744, (21329309839831 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step49_accepted : step49.check = true := by
  apply step49.check_of_parts ABCFlow.Leg3Trace.Q2.step49_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2

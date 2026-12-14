/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState74
import ABCFlow.Leg7Data.Q1TangentState73
import ABCFlow.Leg7Trace.Q1Step73

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step73 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step73
  inputBox := box73
  outputBox := box74
  tubeBox := ![![⟨(35883320277583 : ℚ) / 144115188075855872, (164325425790587 : ℚ) / 576460752303423488⟩, ⟨(-162747692556269 : ℚ) / 576460752303423488, (-72000983166103 : ℚ) / 288230376151711744⟩, ⟨(8234685271665 : ℚ) / 576460752303423488, (35749871762209 : ℚ) / 576460752303423488⟩], ![⟨(637717858661711 : ℚ) / 576460752303423488, (1522085274667423 : ℚ) / 1152921504606846976⟩, ⟨(-908845231809159 : ℚ) / 576460752303423488, (-1573136295598201 : ℚ) / 1152921504606846976⟩, ⟨(561298570840891 : ℚ) / 1152921504606846976, (104757165829909 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step73_accepted : step73.check = true := by
  apply step73.check_of_parts ABCFlow.Leg7Trace.Q1.step73_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState31
import ABCFlow.Leg7Data.Q1TangentState30
import ABCFlow.Leg7Trace.Q1Step30

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step30 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step30
  inputBox := box30
  outputBox := box31
  tubeBox := ![![⟨(8795249776257 : ℚ) / 1152921504606846976, (2514405526371 : ℚ) / 288230376151711744⟩, ⟨(-3107592412637 : ℚ) / 1152921504606846976, (-307809332635 : ℚ) / 144115188075855872⟩, ⟨(7048516168545 : ℚ) / 1152921504606846976, (7858162313345 : ℚ) / 1152921504606846976⟩], ![⟨(10894242063405 : ℚ) / 1152921504606846976, (9846189550193 : ℚ) / 576460752303423488⟩, ⟨(-816356440367763 : ℚ) / 1152921504606846976, (-795129558132621 : ℚ) / 1152921504606846976⟩, ⟨(-750355789300473 : ℚ) / 1152921504606846976, (-735030027360845 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step30_accepted : step30.check = true := by
  apply step30.check_of_parts ABCFlow.Leg7Trace.Q1.step30_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1

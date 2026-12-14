/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState24
import ABCFlow.Leg7Data.Q3TangentState23
import ABCFlow.Leg7Trace.Q3Step23

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step23 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step23
  inputBox := box23
  outputBox := box24
  tubeBox := ![![⟨(3617737152813 : ℚ) / 1152921504606846976, (4091848680877 : ℚ) / 1152921504606846976⟩, ⟨(-572967814167 : ℚ) / 1152921504606846976, (-58599142433 : ℚ) / 144115188075855872⟩, ⟨(871944764781 : ℚ) / 288230376151711744, (3842057397691 : ℚ) / 1152921504606846976⟩], ![⟨(-43662322866679 : ℚ) / 1152921504606846976, (-17374620296367 : ℚ) / 576460752303423488⟩, ⟨(-161610749709125 : ℚ) / 288230376151711744, (-616089649282363 : ℚ) / 1152921504606846976⟩, ⟨(-305408166489911 : ℚ) / 576460752303423488, (-291215436527121 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step23_accepted : step23.check = true := by
  apply step23.check_of_parts ABCFlow.Leg7Trace.Q3.step23_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3

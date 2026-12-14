/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState24
import ABCFlow.Leg4Data.Q2TangentState23
import ABCFlow.Leg4Trace.Q2Step23

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step23 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step23
  inputBox := box23
  outputBox := box24
  tubeBox := ![![⟨(1484344727415 : ℚ) / 576460752303423488, (3364566335085 : ℚ) / 1152921504606846976⟩, ⟨(-58830105799 : ℚ) / 144115188075855872, (-375291217781 : ℚ) / 1152921504606846976⟩, ⟨(2874808719587 : ℚ) / 1152921504606846976, (3168535197631 : ℚ) / 1152921504606846976⟩], ![⟨(-23372655938107 : ℚ) / 576460752303423488, (-38088348384089 : ℚ) / 1152921504606846976⟩, ⟨(-310546160769845 : ℚ) / 576460752303423488, (-594192869275023 : ℚ) / 1152921504606846976⟩, ⟨(-584491728269453 : ℚ) / 1152921504606846976, (-139712489427317 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step23_accepted : step23.check = true := by
  apply step23.check_of_parts ABCFlow.Leg4Trace.Q2.step23_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2

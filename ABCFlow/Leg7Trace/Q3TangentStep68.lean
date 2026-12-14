/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState69
import ABCFlow.Leg7Data.Q3TangentState68
import ABCFlow.Leg7Trace.Q3Step68

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step68 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step68
  inputBox := box68
  outputBox := box69
  tubeBox := ![![⟨(521975518437725 : ℚ) / 1152921504606846976, (146936945284853 : ℚ) / 288230376151711744⟩, ⟨(-283263419675879 : ℚ) / 576460752303423488, (-504644948622299 : ℚ) / 1152921504606846976⟩, ⟨(309944111020129 : ℚ) / 1152921504606846976, (381635946442029 : ℚ) / 1152921504606846976⟩], ![⟨(2653088646849709 : ℚ) / 1152921504606846976, (3043298215930283 : ℚ) / 1152921504606846976⟩, ⟨(-3332898000331533 : ℚ) / 1152921504606846976, (-2947563928092265 : ℚ) / 1152921504606846976⟩, ⟨(1025755828609849 : ℚ) / 576460752303423488, (151661696867913 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step68_accepted : step68.check = true := by
  apply step68.check_of_parts ABCFlow.Leg7Trace.Q3.step68_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3

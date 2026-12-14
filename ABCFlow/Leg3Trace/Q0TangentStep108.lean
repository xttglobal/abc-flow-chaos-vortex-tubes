/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState109
import ABCFlow.Leg3Data.Q0TangentState108
import ABCFlow.Leg3Trace.Q0Step108

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step108 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step108
  inputBox := box108
  outputBox := box109
  tubeBox := ![![⟨(-21997671569085 : ℚ) / 1152921504606846976, (-91348332641 : ℚ) / 72057594037927936⟩, ⟨(-378754976562357 : ℚ) / 1152921504606846976, (-161580034180459 : ℚ) / 576460752303423488⟩, ⟨(-26766135429311 : ℚ) / 72057594037927936, (-93228426715775 : ℚ) / 288230376151711744⟩], ![⟨(712497544433 : ℚ) / 36028797018963968, (107462266648085 : ℚ) / 1152921504606846976⟩, ⟨(-772683373578495 : ℚ) / 576460752303423488, (-81768986690569 : ℚ) / 72057594037927936⟩, ⟨(-849852663034745 : ℚ) / 576460752303423488, (-46124530790857 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step108_accepted : step108.check = true := by
  apply step108.check_of_parts ABCFlow.Leg3Trace.Q0.step108_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0

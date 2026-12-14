/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState28
import ABCFlow.Leg3Data.Q1TangentState27
import ABCFlow.Leg3Trace.Q1Step27

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step27 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step27
  inputBox := box27
  outputBox := box28
  tubeBox := ![![⟨(5235960965395 : ℚ) / 1152921504606846976, (5966529778839 : ℚ) / 1152921504606846976⟩, ⟨(-1390556945859 : ℚ) / 1152921504606846976, (-536898217469 : ℚ) / 576460752303423488⟩, ⟨(4544726846707 : ℚ) / 1152921504606846976, (2518448182019 : ℚ) / 576460752303423488⟩], ![⟨(-12144580666991 : ℚ) / 1152921504606846976, (-4331599139343 : ℚ) / 1152921504606846976⟩, ⟨(-712890311090959 : ℚ) / 1152921504606846976, (-690400609915743 : ℚ) / 1152921504606846976⟩, ⟨(-660502436296353 : ℚ) / 1152921504606846976, (-80179703087271 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step27_accepted : step27.check = true := by
  apply step27.check_of_parts ABCFlow.Leg3Trace.Q1.step27_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1

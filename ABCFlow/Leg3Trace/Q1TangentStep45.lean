/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState46
import ABCFlow.Leg3Data.Q1TangentState45
import ABCFlow.Leg3Trace.Q1Step45

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step45 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step45
  inputBox := box45
  outputBox := box46
  tubeBox := ![![⟨(35705032263381 : ℚ) / 576460752303423488, (83665090290155 : ℚ) / 1152921504606846976⟩, ⟨(-57237562734077 : ℚ) / 1152921504606846976, (-47538553851001 : ℚ) / 1152921504606846976⟩, ⟨(6204694816765 : ℚ) / 144115188075855872, (7327362139829 : ℚ) / 144115188075855872⟩], ![⟨(414384958229289 : ℚ) / 1152921504606846976, (491338411723813 : ℚ) / 1152921504606846976⟩, ⟨(-919217503926409 : ℚ) / 1152921504606846976, (-879859688903017 : ℚ) / 1152921504606846976⟩, ⟨(-118701115603479 : ℚ) / 576460752303423488, (-9364353063809 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step45_accepted : step45.check = true := by
  apply step45.check_of_parts ABCFlow.Leg3Trace.Q1.step45_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1

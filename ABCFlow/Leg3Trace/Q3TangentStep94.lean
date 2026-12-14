/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState95
import ABCFlow.Leg3Data.Q3TangentState94
import ABCFlow.Leg3Trace.Q3Step94

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step94 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step94
  inputBox := box94
  outputBox := box95
  tubeBox := ![![⟨(-24079260682523 : ℚ) / 144115188075855872, (-162640465060227 : ℚ) / 1152921504606846976⟩, ⟨(-1018678198413827 : ℚ) / 1152921504606846976, (-468316811753987 : ℚ) / 576460752303423488⟩, ⟨(-262336938740615 : ℚ) / 288230376151711744, (-967057811154211 : ℚ) / 1152921504606846976⟩], ![⟨(-97424650785951 : ℚ) / 144115188075855872, (-334352627273719 : ℚ) / 576460752303423488⟩, ⟨(-4180316502379491 : ℚ) / 1152921504606846976, (-1915148995189951 : ℚ) / 576460752303423488⟩, ⟨(-2080481997548675 : ℚ) / 576460752303423488, (-475140955864163 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step94_accepted : step94.check = true := by
  apply step94.check_of_parts ABCFlow.Leg3Trace.Q3.step94_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3

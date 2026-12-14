/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState73
import ABCFlow.Leg6Data.Q1TangentState72
import ABCFlow.Leg6Trace.Q1Step72

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step72 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step72
  inputBox := box72
  outputBox := box73
  tubeBox := ![![⟨(-39335569545795 : ℚ) / 576460752303423488, (-67520686845249 : ℚ) / 1152921504606846976⟩, ⟨(-104809647272209 : ℚ) / 1152921504606846976, (-47018921966355 : ℚ) / 576460752303423488⟩, ⟨(34806281358767 : ℚ) / 1152921504606846976, (6037097600301 : ℚ) / 144115188075855872⟩], ![⟨(-337742796139923 : ℚ) / 576460752303423488, (-35691216344681 : ℚ) / 72057594037927936⟩, ⟨(-572700207267135 : ℚ) / 576460752303423488, (-525534015293793 : ℚ) / 576460752303423488⟩, ⟨(240841641237843 : ℚ) / 1152921504606846976, (386947194939783 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step72_accepted : step72.check = true := by
  apply step72.check_of_parts ABCFlow.Leg6Trace.Q1.step72_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

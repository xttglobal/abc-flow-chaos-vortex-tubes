/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState111
import ABCFlow.Leg7Data.Q2TangentState110
import ABCFlow.Leg7Trace.Q2Step110

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step110 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step110
  inputBox := box110
  outputBox := box111
  tubeBox := ![![⟨(-4401668684327 : ℚ) / 1152921504606846976, (10037210585019 : ℚ) / 576460752303423488⟩, ⟨(-13266267626583 : ℚ) / 36028797018963968, (-360122560504363 : ℚ) / 1152921504606846976⟩, ⟨(-122388041403043 : ℚ) / 288230376151711744, (-427939035090889 : ℚ) / 1152921504606846976⟩], ![⟨(55847905552753 : ℚ) / 576460752303423488, (100537554660453 : ℚ) / 576460752303423488⟩, ⟨(-764136501101807 : ℚ) / 576460752303423488, (-641276633944143 : ℚ) / 576460752303423488⟩, ⟨(-858504634821341 : ℚ) / 576460752303423488, (-1496324955544193 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step110_accepted : step110.check = true := by
  apply step110.check_of_parts ABCFlow.Leg7Trace.Q2.step110_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

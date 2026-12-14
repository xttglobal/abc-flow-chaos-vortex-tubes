/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState69
import ABCFlow.Leg3Data.Q3TangentState68
import ABCFlow.Leg3Trace.Q3Step68

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step68 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step68
  inputBox := box68
  outputBox := box69
  tubeBox := ![![⟨(11179838976431 : ℚ) / 36028797018963968, (50971260538781 : ℚ) / 144115188075855872⟩, ⟨(-49245095682065 : ℚ) / 144115188075855872, (-346697201185203 : ℚ) / 1152921504606846976⟩, ⟨(188417670168665 : ℚ) / 1152921504606846976, (60833984872023 : ℚ) / 288230376151711744⟩], ![⟨(2067908517071413 : ℚ) / 1152921504606846976, (301278377014959 : ℚ) / 144115188075855872⟩, ⟨(-2672251809896543 : ℚ) / 1152921504606846976, (-2331710897056165 : ℚ) / 1152921504606846976⟩, ⟨(1538188342162997 : ℚ) / 1152921504606846976, (934873755605207 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step68_accepted : step68.check = true := by
  apply step68.check_of_parts ABCFlow.Leg3Trace.Q3.step68_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3

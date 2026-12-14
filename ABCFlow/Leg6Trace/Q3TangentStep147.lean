/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState148
import ABCFlow.Leg6Data.Q3TangentState147
import ABCFlow.Leg6Trace.Q3Step147

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step147 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step147
  inputBox := box147
  outputBox := box148
  tubeBox := ![![⟨(-74487522400829 : ℚ) / 1152921504606846976, (-35859423974683 : ℚ) / 1152921504606846976⟩, ⟨(89983652329673 : ℚ) / 144115188075855872, (825584407923243 : ℚ) / 1152921504606846976⟩, ⟨(815722770410093 : ℚ) / 1152921504606846976, (459739277280701 : ℚ) / 576460752303423488⟩], ![⟨(-21909102962283 : ℚ) / 288230376151711744, (11351432427139 : ℚ) / 1152921504606846976⟩, ⟨(-1108435920900019 : ℚ) / 576460752303423488, (-968271613037561 : ℚ) / 576460752303423488⟩, ⟨(-2028982088451421 : ℚ) / 1152921504606846976, (-1728416088463553 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step147_accepted : step147.check = true := by
  apply step147.check_of_parts ABCFlow.Leg6Trace.Q3.step147_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState116
import ABCFlow.Leg6Data.Q2TangentState115
import ABCFlow.Leg6Trace.Q2Step115

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step115 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step115
  inputBox := box115
  outputBox := box116
  tubeBox := ![![⟨(-572945076293173 : ℚ) / 1152921504606846976, (-494907879388485 : ℚ) / 1152921504606846976⟩, ⟨(11488129742821 : ℚ) / 36028797018963968, (110312014459629 : ℚ) / 288230376151711744⟩, ⟨(-222380353176853 : ℚ) / 576460752303423488, (-193296235767549 : ℚ) / 576460752303423488⟩], ![⟨(2157864824532045 : ℚ) / 1152921504606846976, (2518734146341139 : ℚ) / 1152921504606846976⟩, ⟨(-1361975365284025 : ℚ) / 576460752303423488, (-2397917259965721 : ℚ) / 1152921504606846976⟩, ⟨(336352467063811 : ℚ) / 288230376151711744, (1692877990085527 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step115_accepted : step115.check = true := by
  apply step115.check_of_parts ABCFlow.Leg6Trace.Q2.step115_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2

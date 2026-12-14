/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState125
import ABCFlow.Leg6Data.Q3TangentState124
import ABCFlow.Leg6Trace.Q3Step124

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step124 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step124
  inputBox := box124
  outputBox := box125
  tubeBox := ![![⟨(-504971519568795 : ℚ) / 576460752303423488, (-240589100985227 : ℚ) / 288230376151711744⟩, ⟨(882714446620335 : ℚ) / 1152921504606846976, (459004149317313 : ℚ) / 576460752303423488⟩, ⟨(-23069880049729 : ℚ) / 36028797018963968, (-85418151990927 : ℚ) / 144115188075855872⟩], ![⟨(4168854519831865 : ℚ) / 1152921504606846976, (4433695537216507 : ℚ) / 1152921504606846976⟩, ⟨(-297351776551023 : ℚ) / 72057594037927936, (-4533951329104565 : ℚ) / 1152921504606846976⟩, ⟨(3498571119386981 : ℚ) / 1152921504606846976, (1849018536578205 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step124_accepted : step124.check = true := by
  apply step124.check_of_parts ABCFlow.Leg6Trace.Q3.step124_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

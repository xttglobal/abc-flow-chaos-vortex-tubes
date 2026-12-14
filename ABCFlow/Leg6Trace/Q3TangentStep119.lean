/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState120
import ABCFlow.Leg6Data.Q3TangentState119
import ABCFlow.Leg6Trace.Q3Step119

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step119 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step119
  inputBox := box119
  outputBox := box120
  tubeBox := ![![⟨(-453418500990607 : ℚ) / 576460752303423488, (-816402883978713 : ℚ) / 1152921504606846976⟩, ⟨(683408019681589 : ℚ) / 1152921504606846976, (774576895072785 : ℚ) / 1152921504606846976⟩, ⟨(-693720979461003 : ℚ) / 1152921504606846976, (-625811656967985 : ℚ) / 1152921504606846976⟩], ![⟨(1804272062110197 : ℚ) / 576460752303423488, (125988226641415 : ℚ) / 36028797018963968⟩, ⟨(-1051296991566343 : ℚ) / 288230376151711744, (-3786234444389873 : ℚ) / 1152921504606846976⟩, ⟨(172811803844011 : ℚ) / 72057594037927936, (3171786213892683 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step119_accepted : step119.check = true := by
  apply step119.check_of_parts ABCFlow.Leg6Trace.Q3.step119_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

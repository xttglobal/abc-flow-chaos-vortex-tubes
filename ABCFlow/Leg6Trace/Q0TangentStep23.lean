/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState24
import ABCFlow.Leg6Data.Q0TangentState23
import ABCFlow.Leg6Trace.Q0Step23

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step23 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step23
  inputBox := box23
  outputBox := box24
  tubeBox := ![![⟨(-14122447400945 : ℚ) / 1152921504606846976, (-3089266947855 : ℚ) / 288230376151711744⟩, ⟨(-4091467115189 : ℚ) / 144115188075855872, (-30611286944799 : ℚ) / 1152921504606846976⟩, ⟨(-10673172364371 : ℚ) / 1152921504606846976, (-8613715501159 : ℚ) / 1152921504606846976⟩], ![⟨(-135274372049997 : ℚ) / 576460752303423488, (-248997409993235 : ℚ) / 1152921504606846976⟩, ⟨(38888297526201 : ℚ) / 72057594037927936, (709245776276379 : ℚ) / 1152921504606846976⟩, ⟨(403295303972981 : ℚ) / 576460752303423488, (28309182796523 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step23_accepted : step23.check = true := by
  apply step23.check_of_parts ABCFlow.Leg6Trace.Q0.step23_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

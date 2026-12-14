/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState113
import ABCFlow.Leg6Data.Q3TangentState112
import ABCFlow.Leg6Trace.Q3Step112

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step112 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step112
  inputBox := box112
  outputBox := box113
  tubeBox := ![![⟨(-368197717339733 : ℚ) / 1152921504606846976, (-314364008018883 : ℚ) / 1152921504606846976⟩, ⟨(201385223650969 : ℚ) / 1152921504606846976, (125091925224199 : ℚ) / 576460752303423488⟩, ⟨(-294120640059765 : ℚ) / 1152921504606846976, (-255586647527245 : ℚ) / 1152921504606846976⟩], ![⟨(1351957569108779 : ℚ) / 1152921504606846976, (1599013017245451 : ℚ) / 1152921504606846976⟩, ⟨(-1917497751435501 : ℚ) / 1152921504606846976, (-1717767657088833 : ℚ) / 1152921504606846976⟩, ⟨(269247647621573 : ℚ) / 576460752303423488, (393340419002983 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step112_accepted : step112.check = true := by
  apply step112.check_of_parts ABCFlow.Leg6Trace.Q3.step112_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

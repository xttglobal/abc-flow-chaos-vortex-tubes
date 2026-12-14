/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState160
import ABCFlow.Leg6Data.Q3TangentState159
import ABCFlow.Leg6Trace.Q3Step159

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step159 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step159
  inputBox := box159
  outputBox := box160
  tubeBox := ![![⟨(188398292992589 : ℚ) / 576460752303423488, (199466038613007 : ℚ) / 576460752303423488⟩, ⟨(907052334441931 : ℚ) / 576460752303423488, (1930085800930225 : ℚ) / 1152921504606846976⟩, ⟨(958533399572043 : ℚ) / 576460752303423488, (2025623763973971 : ℚ) / 1152921504606846976⟩], ![⟨(-890092598727327 : ℚ) / 1152921504606846976, (-786870174905305 : ℚ) / 1152921504606846976⟩, ⟨(-4877018210953979 : ℚ) / 1152921504606846976, (-282670733059829 : ℚ) / 72057594037927936⟩, ⟨(-2422570604458883 : ℚ) / 576460752303423488, (-4512774020062803 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step159_accepted : step159.check = true := by
  apply step159.check_of_parts ABCFlow.Leg6Trace.Q3.step159_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState109
import ABCFlow.Leg6Data.Q2TangentState108
import ABCFlow.Leg6Trace.Q2Step108

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step108 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step108
  inputBox := box108
  outputBox := box109
  tubeBox := ![![⟨(-24717860257753 : ℚ) / 144115188075855872, (-168427954645355 : ℚ) / 1152921504606846976⟩, ⟨(71471109909117 : ℚ) / 1152921504606846976, (97355265265579 : ℚ) / 1152921504606846976⟩, ⟨(-175969799921985 : ℚ) / 1152921504606846976, (-39264375773539 : ℚ) / 288230376151711744⟩], ![⟨(87908044598511 : ℚ) / 144115188075855872, (417803447857109 : ℚ) / 576460752303423488⟩, ⟨(-168237677119973 : ℚ) / 144115188075855872, (-1263265808499883 : ℚ) / 1152921504606846976⟩, ⟨(-78661905080813 : ℚ) / 576460752303423488, (-4414520452587 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step108_accepted : step108.check = true := by
  apply step108.check_of_parts ABCFlow.Leg6Trace.Q2.step108_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2

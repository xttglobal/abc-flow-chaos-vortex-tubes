/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState32
import ABCFlow.Leg6Data.Q1TangentState31
import ABCFlow.Leg6Trace.Q1Step31

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step31 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step31
  inputBox := box31
  outputBox := box32
  tubeBox := ![![⟨(6425850192195 : ℚ) / 1152921504606846976, (9232014823527 : ℚ) / 1152921504606846976⟩, ⟨(-42281199527045 : ℚ) / 1152921504606846976, (-41214910564721 : ℚ) / 1152921504606846976⟩, ⟨(-18875254666925 : ℚ) / 1152921504606846976, (-17284201897725 : ℚ) / 1152921504606846976⟩], ![⟨(-245347935661615 : ℚ) / 1152921504606846976, (-204642322036783 : ℚ) / 1152921504606846976⟩, ⟨(541851632247125 : ℚ) / 576460752303423488, (1127907950398343 : ℚ) / 1152921504606846976⟩, ⟨(20497893029581 : ℚ) / 18014398509481984, (1353402455223399 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step31_accepted : step31.check = true := by
  apply step31.check_of_parts ABCFlow.Leg6Trace.Q1.step31_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

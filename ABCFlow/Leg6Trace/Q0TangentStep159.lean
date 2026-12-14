/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState160
import ABCFlow.Leg6Data.Q0TangentState159
import ABCFlow.Leg6Trace.Q0Step159

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step159 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step159
  inputBox := box159
  outputBox := box160
  tubeBox := ![![⟨(375537101672969 : ℚ) / 1152921504606846976, (99510140751519 : ℚ) / 288230376151711744⟩, ⟨(904293492626701 : ℚ) / 576460752303423488, (481395347843909 : ℚ) / 288230376151711744⟩, ⟨(477883581757569 : ℚ) / 288230376151711744, (2021209925430433 : ℚ) / 1152921504606846976⟩], ![⟨(-879633166661927 : ℚ) / 1152921504606846976, (-388167180616791 : ℚ) / 576460752303423488⟩, ⟨(-4828104663369753 : ℚ) / 1152921504606846976, (-4474285250108919 : ℚ) / 1152921504606846976⟩, ⟨(-2397936934549873 : ℚ) / 576460752303423488, (-4463553280441027 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step159_accepted : step159.check = true := by
  apply step159.check_of_parts ABCFlow.Leg6Trace.Q0.step159_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

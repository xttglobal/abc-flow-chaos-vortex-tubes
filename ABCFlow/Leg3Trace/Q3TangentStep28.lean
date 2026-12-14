/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState29
import ABCFlow.Leg3Data.Q3TangentState28
import ABCFlow.Leg3Trace.Q3Step28

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step28 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step28
  inputBox := box28
  outputBox := box29
  tubeBox := ![![⟨(745198985077 : ℚ) / 144115188075855872, (1701424398707 : ℚ) / 288230376151711744⟩, ⟨(-1783799050969 : ℚ) / 1152921504606846976, (-1387494070587 : ℚ) / 1152921504606846976⟩, ⟨(1258340495805 : ℚ) / 288230376151711744, (5590700556155 : ℚ) / 1152921504606846976⟩], ![⟨(-4256304108509 : ℚ) / 1152921504606846976, (3835157237155 : ℚ) / 1152921504606846976⟩, ⟨(-91502011606451 : ℚ) / 144115188075855872, (-355610378563397 : ℚ) / 576460752303423488⟩, ⟨(-337267554952325 : ℚ) / 576460752303423488, (-328956590960059 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step28_accepted : step28.check = true := by
  apply step28.check_of_parts ABCFlow.Leg3Trace.Q3.step28_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3

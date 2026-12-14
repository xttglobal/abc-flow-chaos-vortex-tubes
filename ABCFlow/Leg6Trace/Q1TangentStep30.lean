/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState31
import ABCFlow.Leg6Data.Q1TangentState30
import ABCFlow.Leg6Trace.Q1Step30

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step30 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step30
  inputBox := box30
  outputBox := box31
  tubeBox := ![![⟨(925861300709 : ℚ) / 288230376151711744, (6695911157335 : ℚ) / 1152921504606846976⟩, ⟨(-2666056474891 : ℚ) / 72057594037927936, (-42125222582131 : ℚ) / 1152921504606846976⟩, ⟨(-19572924838113 : ℚ) / 1152921504606846976, (-18833768361595 : ℚ) / 1152921504606846976⟩], ![⟨(-138070857029807 : ℚ) / 576460752303423488, (-244498188641243 : ℚ) / 1152921504606846976⟩, ⟨(559515148970415 : ℚ) / 576460752303423488, (1144277403204537 : ℚ) / 1152921504606846976⟩, ⟨(335946707741487 : ℚ) / 288230376151711744, (1369043145618321 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step30_accepted : step30.check = true := by
  apply step30.check_of_parts ABCFlow.Leg6Trace.Q1.step30_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

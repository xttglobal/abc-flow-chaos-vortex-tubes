/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState125
import ABCFlow.Leg8Data.Q1TangentState124
import ABCFlow.Leg8Trace.Q1Step124

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step124 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step124
  inputBox := box124
  outputBox := box125
  tubeBox := ![![⟨(437695269556847 : ℚ) / 1152921504606846976, (518611611052991 : ℚ) / 1152921504606846976⟩, ⟨(146224896980681 : ℚ) / 576460752303423488, (93620461327255 : ℚ) / 288230376151711744⟩, ⟨(-151172992642531 : ℚ) / 288230376151711744, (-524417457575727 : ℚ) / 1152921504606846976⟩], ![⟨(1795601818300629 : ℚ) / 1152921504606846976, (1076901928576853 : ℚ) / 576460752303423488⟩, ⟨(1299638113885973 : ℚ) / 1152921504606846976, (414250667756547 : ℚ) / 288230376151711744⟩, ⟨(-2504305792480735 : ℚ) / 1152921504606846976, (-2131261066150433 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step124_accepted : step124.check = true := by
  apply step124.check_of_parts ABCFlow.Leg8Trace.Q1.step124_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1

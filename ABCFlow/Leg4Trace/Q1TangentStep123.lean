/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState124
import ABCFlow.Leg4Data.Q1TangentState123
import ABCFlow.Leg4Trace.Q1Step123

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step123 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step123
  inputBox := box123
  outputBox := box124
  tubeBox := ![![⟨(72156684360451 : ℚ) / 288230376151711744, (85927799303333 : ℚ) / 288230376151711744⟩, ⟨(67520804251957 : ℚ) / 576460752303423488, (98675399706313 : ℚ) / 576460752303423488⟩, ⟨(-27421004450297 : ℚ) / 72057594037927936, (-386557120445623 : ℚ) / 1152921504606846976⟩], ![⟨(1177050661179717 : ℚ) / 1152921504606846976, (1421524011717095 : ℚ) / 1152921504606846976⟩, ⟨(39737130029731 : ℚ) / 72057594037927936, (112932584443663 : ℚ) / 144115188075855872⟩, ⟨(-1776223859332781 : ℚ) / 1152921504606846976, (-1523856309940521 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step123_accepted : step123.check = true := by
  apply step123.check_of_parts ABCFlow.Leg4Trace.Q1.step123_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1

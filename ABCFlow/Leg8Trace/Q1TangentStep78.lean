/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState79
import ABCFlow.Leg8Data.Q1TangentState78
import ABCFlow.Leg8Trace.Q1Step78

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step78 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step78
  inputBox := box78
  outputBox := box79
  tubeBox := ![![⟨(79253704092291 : ℚ) / 576460752303423488, (43512611089381 : ℚ) / 288230376151711744⟩, ⟨(-235351936968395 : ℚ) / 1152921504606846976, (-227688221224301 : ℚ) / 1152921504606846976⟩, ⟨(-104752257757781 : ℚ) / 576460752303423488, (-10866353725115 : ℚ) / 72057594037927936⟩], ![⟨(529374087118863 : ℚ) / 1152921504606846976, (154240467967123 : ℚ) / 288230376151711744⟩, ⟨(-1037516517320023 : ℚ) / 1152921504606846976, (-998096830021239 : ℚ) / 1152921504606846976⟩, ⟨(-234034619972677 : ℚ) / 576460752303423488, (-316938504655349 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step78_accepted : step78.check = true := by
  apply step78.check_of_parts ABCFlow.Leg8Trace.Q1.step78_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1

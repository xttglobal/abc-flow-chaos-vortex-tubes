/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState115
import ABCFlow.Leg8Data.Q2TangentState114
import ABCFlow.Leg8Trace.Q2Step114

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step114 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step114
  inputBox := box114
  outputBox := box115
  tubeBox := ![![⟨(88036306976973 : ℚ) / 1152921504606846976, (54716831300569 : ℚ) / 576460752303423488⟩, ⟨(-178952423318309 : ℚ) / 1152921504606846976, (-136872326393113 : ℚ) / 1152921504606846976⟩, ⟨(-77754120253265 : ℚ) / 288230376151711744, (-145894365800659 : ℚ) / 576460752303423488⟩], ![⟨(25874800479225 : ℚ) / 72057594037927936, (499220038753589 : ℚ) / 1152921504606846976⟩, ⟨(-144459989917635 : ℚ) / 288230376151711744, (-413287585222213 : ℚ) / 1152921504606846976⟩, ⟨(-1103622629833021 : ℚ) / 1152921504606846976, (-1043470561721329 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step114_accepted : step114.check = true := by
  apply step114.check_of_parts ABCFlow.Leg8Trace.Q2.step114_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2

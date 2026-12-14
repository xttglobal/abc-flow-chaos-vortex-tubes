/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState101
import ABCFlow.Leg8Data.Q1TangentState100
import ABCFlow.Leg8Trace.Q1Step100

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step100 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step100
  inputBox := box100
  outputBox := box101
  tubeBox := ![![⟨(-245479456857385 : ℚ) / 1152921504606846976, (-218804530061541 : ℚ) / 1152921504606846976⟩, ⟨(-287594768478261 : ℚ) / 288230376151711744, (-523716092283535 : ℚ) / 576460752303423488⟩, ⟨(-305032140673169 : ℚ) / 288230376151711744, (-1119009682320747 : ℚ) / 1152921504606846976⟩], ![⟨(-744088938658719 : ℚ) / 1152921504606846976, (-159530115412639 : ℚ) / 288230376151711744⟩, ⟨(-488140724979813 : ℚ) / 144115188075855872, (-3538675154544495 : ℚ) / 1152921504606846976⟩, ⟨(-4022008718917563 : ℚ) / 1152921504606846976, (-3666236486840491 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step100_accepted : step100.check = true := by
  apply step100.check_of_parts ABCFlow.Leg8Trace.Q1.step100_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1

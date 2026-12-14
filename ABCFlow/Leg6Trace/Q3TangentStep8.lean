/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState9
import ABCFlow.Leg6Data.Q3TangentState8
import ABCFlow.Leg6Trace.Q3Step8

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step8 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step8
  inputBox := box8
  outputBox := box9
  tubeBox := ![![⟨(-7313984213209 : ℚ) / 576460752303423488, (-14128251341657 : ℚ) / 1152921504606846976⟩, ⟨(-11290001196925 : ℚ) / 1152921504606846976, (-5075394203335 : ℚ) / 576460752303423488⟩, ⟨(1465983844759 : ℚ) / 1152921504606846976, (755735095613 : ℚ) / 576460752303423488⟩], ![⟨(-4570361945849 : ℚ) / 144115188075855872, (-7350818866267 : ℚ) / 288230376151711744⟩, ⟨(15335395977687 : ℚ) / 144115188075855872, (130106228808927 : ℚ) / 1152921504606846976⟩, ⟨(7097356082869 : ℚ) / 72057594037927936, (32934341497343 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step8_accepted : step8.check = true := by
  apply step8.check_of_parts ABCFlow.Leg6Trace.Q3.step8_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

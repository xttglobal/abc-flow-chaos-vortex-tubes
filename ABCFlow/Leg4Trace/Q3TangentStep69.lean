/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState70
import ABCFlow.Leg4Data.Q3TangentState69
import ABCFlow.Leg4Trace.Q3Step69

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step69 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step69
  inputBox := box69
  outputBox := box70
  tubeBox := ![![⟨(201699697514467 : ℚ) / 576460752303423488, (115113816303827 : ℚ) / 288230376151711744⟩, ⟨(-13985119569665 : ℚ) / 36028797018963968, (-393510912050107 : ℚ) / 1152921504606846976⟩, ⟨(113159524708119 : ℚ) / 576460752303423488, (288599982108751 : ℚ) / 1152921504606846976⟩], ![⟨(1024285961429911 : ℚ) / 576460752303423488, (74675719285463 : ℚ) / 36028797018963968⟩, ⟨(-164914115790643 : ℚ) / 72057594037927936, (-2299036104499787 : ℚ) / 1152921504606846976⟩, ⟨(1574551684841849 : ℚ) / 1152921504606846976, (952630571401377 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step69_accepted : step69.check = true := by
  apply step69.check_of_parts ABCFlow.Leg4Trace.Q3.step69_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3

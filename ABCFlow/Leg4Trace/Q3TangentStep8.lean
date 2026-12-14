/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState9
import ABCFlow.Leg4Data.Q3TangentState8
import ABCFlow.Leg4Trace.Q3Step8

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step8 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step8
  inputBox := box8
  outputBox := box9
  tubeBox := ![![⟨(-165746105885 : ℚ) / 1152921504606846976, (-1596648495 : ℚ) / 144115188075855872⟩, ⟨(-351786034973 : ℚ) / 288230376151711744, (-638490814229 : ℚ) / 576460752303423488⟩, ⟨(32098388503 : ℚ) / 36028797018963968, (1077609081033 : ℚ) / 1152921504606846976⟩], ![⟨(-311252650582059 : ℚ) / 1152921504606846976, (-286230652030035 : ℚ) / 1152921504606846976⟩, ⟨(-105451027610691 : ℚ) / 576460752303423488, (-174084578873613 : ℚ) / 1152921504606846976⟩, ⟨(-175306949707645 : ℚ) / 1152921504606846976, (-36773503301227 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step8_accepted : step8.check = true := by
  apply step8.check_of_parts ABCFlow.Leg4Trace.Q3.step8_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3

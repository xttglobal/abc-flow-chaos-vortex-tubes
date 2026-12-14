/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState106
import ABCFlow.Leg6Data.Q3TangentState105
import ABCFlow.Leg6Trace.Q3Step105

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step105 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step105
  inputBox := box105
  outputBox := box106
  tubeBox := ![![⟨(-123676898042273 : ℚ) / 1152921504606846976, (-105589426495649 : ℚ) / 1152921504606846976⟩, ⟨(15925985102217 : ℚ) / 1152921504606846976, (7987359021229 : ℚ) / 288230376151711744⟩, ⟨(-129999650284007 : ℚ) / 1152921504606846976, (-119684809933255 : ℚ) / 1152921504606846976⟩], ![⟨(429690507219737 : ℚ) / 1152921504606846976, (510641823613241 : ℚ) / 1152921504606846976⟩, ⟨(-72971446399211 : ℚ) / 72057594037927936, (-1132363336978549 : ℚ) / 1152921504606846976⟩, ⟨(-489793655838575 : ℚ) / 1152921504606846976, (-194124870708445 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step105_accepted : step105.check = true := by
  apply step105.check_of_parts ABCFlow.Leg6Trace.Q3.step105_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

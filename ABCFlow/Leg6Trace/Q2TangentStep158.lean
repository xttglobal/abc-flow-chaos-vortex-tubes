/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState159
import ABCFlow.Leg6Data.Q2TangentState158
import ABCFlow.Leg6Trace.Q2Step158

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step158 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step158
  inputBox := box158
  outputBox := box159
  tubeBox := ![![⟨(388571947486579 : ℚ) / 1152921504606846976, (101449968975755 : ℚ) / 288230376151711744⟩, ⟨(1908323342775597 : ℚ) / 1152921504606846976, (1975758769851259 : ℚ) / 1152921504606846976⟩, ⟨(2004187839337815 : ℚ) / 1152921504606846976, (2061755720649421 : ℚ) / 1152921504606846976⟩], ![⟨(-923815107968085 : ℚ) / 1152921504606846976, (-856085651395391 : ℚ) / 1152921504606846976⟩, ⟨(-4977062750942807 : ℚ) / 1152921504606846976, (-4740165886799841 : ℚ) / 1152921504606846976⟩, ⟨(-4913879701024549 : ℚ) / 1152921504606846976, (-1176409665000165 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step158_accepted : step158.check = true := by
  apply step158.check_of_parts ABCFlow.Leg6Trace.Q2.step158_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
